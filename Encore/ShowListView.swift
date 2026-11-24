//
    //  Project: Encore
    //  File: ShowListView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct ShowListView: View {
    let status: Show.Status
    @Environment(ShowStore.self) private var store
    @State private var isShowingForm = false

    var body: some View {
        NavigationStack {
            List(store.filteredShows(status: status)) { show in
                NavigationLink(value: show) {
                    VStack(alignment: .leading) {
                        if let photo = show.photo, let image = UIImage(data: photo) {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFill()
                                .frame(minWidth: 0, maxWidth: .infinity)
                                .frame(height: 120)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                        Text(show.artistName)
                            .font(.headline)
                        Text("\(show.venueName), \(show.city)")
                            .foregroundStyle(.secondary)
                        Text(show.date, style: .date)
                            .font(.caption)
                        Text(show.status.rawValue)
                            .font(.caption)
                            .foregroundStyle(.tint)
                    }
                }
                .swipeActions {
                    Button("Delete", systemImage: "trash", role: .destructive) {
                        store.delete(show: show)
                    }
                }
            }
            .navigationTitle(status.rawValue)
            .navigationDestination(for: Show.self) { show in
                ShowDetailView(opened: show)
            }
            .toolbar {
                Button("Add Show", systemImage: "plus") {
                    isShowingForm = true
                }
            }
            .sheet(isPresented: $isShowingForm) {
                ShowFormView(show: nil, isPresented: $isShowingForm)
            }
        }
    }
}

#Preview {
    ShowListView(status: .attended)
        .environment(ShowStore.preview)
}
