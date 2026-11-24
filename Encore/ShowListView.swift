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
    @State private var searchText = ""

    var matchingShows: [Show] {
        let shows = store.filteredShows(status: status)
        if searchText.isEmpty {
            return shows
        }
        return shows.filter { show in
            show.artistName.localizedStandardContains(searchText)
                || show.venueName.localizedStandardContains(searchText)
                || show.city.localizedStandardContains(searchText)
        }
    }

    var emptyMessage: String {
        switch status {
        case .attended:
            "Shows you've been to land here. Tap + to log one."
        case .upcoming:
            "Got tickets? Tap + to add the show."
        }
    }

    var body: some View {
        NavigationStack {
            List(matchingShows) { show in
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
                        if show.status == .upcoming {
                            Text(show.countdown)
                                .font(.caption)
                                .bold()
                        }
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
            .overlay {
                if store.filteredShows(status: status).isEmpty {
                    ContentUnavailableView(
                        "No \(status.rawValue) Shows",
                        systemImage: "music.note.list",
                        description: Text(emptyMessage)
                    )
                } else if matchingShows.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                }
            }
            .navigationTitle(status.rawValue)
            .searchable(text: $searchText)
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
