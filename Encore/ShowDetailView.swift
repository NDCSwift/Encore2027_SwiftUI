//
    //  Project: Encore
    //  File: ShowDetailView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct ShowDetailView: View {
    let opened: Show
    @Environment(ShowStore.self) private var store
    @State private var isEditing = false
    @State private var isMarkingAttended = false
    @State private var newSong = ""
    @State private var isSharing = false
    @State private var isPortrait = false

    var show: Show {
        if let latest = store.find(id: opened.id) {
            latest
        } else {
            opened
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let photo = show.photo, let image = UIImage(data: photo) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(minWidth: 0, maxWidth: .infinity)
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .accessibilityLabel("Photo from \(show.artistName)")
            }
            switch show.status {
            case .attended:
                Label(show.status.rawValue, systemImage: "checkmark.seal.fill")
                    .foregroundStyle(.green)
                if show.rating > 0 {
                    StarRatingView(rating: .constant(show.rating))
                        .allowsHitTesting(false)
                }
            case .upcoming:
                Label(show.status.rawValue, systemImage: "calendar")
                    .foregroundStyle(.orange)
                Button("Mark Attended") {
                    isMarkingAttended = true
                }
                .buttonStyle(.borderedProminent)
            }
            Text("\(show.venueName), \(show.city)")
                .font(.title3)
            Text(show.date, style: .date)
                .foregroundStyle(.secondary)
            if let notes = show.notes {
                Text(notes)
            }
            Text("Setlist")
                .font(.headline)
            HStack {
                TextField("Add a song", text: $newSong)
                    .textFieldStyle(.roundedBorder)
                Button("Add") {
                    store.addSong(title: newSong, show: show)
                    newSong = ""
                }
                .disabled(newSong.isEmpty)
            }
            List(show.setlist, id: \.self) { song in
                Text(song)
                    .swipeActions {
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            store.deleteSong(title: song, show: show)
                        }
                    }
            }
            .listStyle(.plain)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .navigationTitle(show.artistName)
        .toolbar {
            Button("Edit") {
                isEditing = true
            }
            Button("Share", systemImage: "square.and.arrow.up") {
                isSharing = true
            }
        }
        .sheet(isPresented: $isEditing) {
            ShowFormView(show: show, isPresented: $isEditing)
        }
        .sheet(isPresented: $isMarkingAttended) {
            MarkAttendedView(show: show, isPresented: $isMarkingAttended)
        }
        .sheet(isPresented: $isSharing) {
            VStack(spacing: 20) {
                Picker("Shape", selection: $isPortrait) {
                    Text("Square").tag(false)
                    Text("Portrait").tag(true)
                }
                .pickerStyle(.segmented)
                if let stub = renderStub() {
                    stub
                        .resizable()
                        .scaledToFit()
                    ShareLink(item: stub, preview: SharePreview(show.artistName, image: stub))
                        .buttonStyle(.borderedProminent)
                }
            }
            .padding()
        }
    }

    func renderStub() -> Image? {
        let renderer = ImageRenderer(content: TicketStubView(show: show, isPortrait: isPortrait))
        renderer.scale = 3
        if let uiImage = renderer.uiImage {
            return Image(uiImage: uiImage)
        }
        return nil
    }
}

#Preview {
    NavigationStack {
        ShowDetailView(opened: ShowStore.preview.shows[0])
    }
    .environment(ShowStore.preview)
}
