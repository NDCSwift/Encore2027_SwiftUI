//
    //  Project: Encore
    //  File: ShowFormView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI
import PhotosUI

struct ShowFormView: View {
    let show: Show?
    @Binding var isPresented: Bool
    @Environment(ShowStore.self) private var store

    @State private var artistName = ""
    @State private var venueName = ""
    @State private var city = ""
    @State private var date = Date.now
    @State private var status = Show.Status.upcoming
    @State private var notes = ""
    @State private var photo: Data?
    @State private var pickedItem: PhotosPickerItem?

    var isValid: Bool {
        !artistName.isEmpty && !venueName.isEmpty && !city.isEmpty
    }

    var title: String {
        if show == nil {
            "New Show"
        } else {
            "Edit Show"
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Show") {
                    TextField("Artist", text: $artistName)
                    TextField("Venue", text: $venueName)
                    TextField("City", text: $city)
                }
                Section("When") {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    Picker("Status", selection: $status) {
                        Text("Attended").tag(Show.Status.attended)
                        Text("Upcoming").tag(Show.Status.upcoming)
                    }
                    .pickerStyle(.segmented)
                }
                Section("Notes") {
                    TextField("Notes", text: $notes, axis: .vertical)
                }
                Section("Photo") {
                    PhotosPicker("Choose Photo", selection: $pickedItem, matching: .images)
                    if let photo, let image = UIImage(data: photo) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 200)
                    }
                }
            }
            .navigationTitle(title)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if let show {
                            saveEdits(show: show)
                        } else {
                            addNewShow()
                        }
                        isPresented = false
                    }
                    .disabled(!isValid)
                }
            }
            .onAppear {
                if let show {
                    artistName = show.artistName
                    venueName = show.venueName
                    city = show.city
                    date = show.date
                    status = show.status
                    if let savedNotes = show.notes {
                        notes = savedNotes
                    }
                    photo = show.photo
                }
            }
            .task(id: pickedItem) {
                if let pickedItem, let data = try? await pickedItem.loadTransferable(type: Data.self) {
                    photo = data
                }
            }
        }
    }

    func addNewShow() {
        let newShow = Show(
            artistName: artistName,
            venueName: venueName,
            city: city,
            status: status,
            date: date
        )
        if !notes.isEmpty {
            newShow.notes = notes
        }
        newShow.photo = photo
        store.add(show: newShow)
    }

    func saveEdits(show: Show) {
        let edited = show
        edited.artistName = artistName
        edited.venueName = venueName
        edited.city = city
        edited.status = status
        edited.date = date
        edited.notes = nil
        if !notes.isEmpty {
            edited.notes = notes
        }
        edited.photo = photo
        store.update(show: edited)
    }
}

#Preview {
    ShowFormView(show: nil, isPresented: .constant(true))
        .environment(ShowStore.preview)
}
