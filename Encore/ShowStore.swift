//
    //  Project: Encore
    //  File: ShowStore.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI
import SwiftData

@Observable
class ShowStore {
    var shows: [Show] = []
    var saveFailed = false
    let container: ModelContainer
    let context: ModelContext

    init(inMemory: Bool) {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: inMemory)
        container = try! ModelContainer(for: Show.self, configurations: configuration)
        context = container.mainContext
        fetchShows()
    }

    func fetchShows() {
        let descriptor = FetchDescriptor(sortBy: [SortDescriptor(\Show.date)])
        if let fetched = try? context.fetch(descriptor) {
            shows = fetched
        }
    }

    func saveChanges() {
        do {
            try context.save()
        } catch {
            saveFailed = true
        }
    }

    func filteredShows(status: Show.Status) -> [Show] {
        shows.filter { show in
            show.status == status
        }
    }

    func find(id: UUID) -> Show? {
        shows.first { show in
            show.id == id
        }
    }

    func add(show: Show) {
        context.insert(show)
        saveChanges()
        fetchShows()
    }

    func update(show: Show) {
        saveChanges()
        fetchShows()
    }

    func delete(show: Show) {
        context.delete(show)
        saveChanges()
        fetchShows()
    }

    func markAttended(show: Show, rating: Int) {
        show.status = .attended
        show.rating = rating
        saveChanges()
        fetchShows()
    }

    func addSong(title: String, show: Show) {
        show.setlist.append(title)
        saveChanges()
    }

    func deleteSong(title: String, show: Show) {
        if let index = show.setlist.firstIndex(of: title) {
            show.setlist.remove(at: index)
            saveChanges()
        }
    }

    static let preview = makePreview()

    static func makePreview() -> ShowStore {
        let store = ShowStore(inMemory: true)
        let samples = [
            Show(
                artistName: "Arctic Monkeys",
                venueName: "Madison Square Garden",
                city: "New York",
                status: .attended,
                date: Date.now.addingTimeInterval(-120 * 86_400)
            ),
            Show(
                artistName: "Phoebe Bridgers",
                venueName: "Red Rocks Amphitheatre",
                city: "Morrison",
                status: .attended,
                date: Date.now.addingTimeInterval(-30 * 86_400)
            ),
            Show(
                artistName: "Fleet Foxes",
                venueName: "The Fillmore",
                city: "San Francisco",
                status: .upcoming,
                date: Date.now.addingTimeInterval(21 * 86_400)
            )
        ]
        samples.forEach { show in
            store.add(show: show)
        }
        return store
    }
}
