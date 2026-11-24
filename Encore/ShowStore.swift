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

@Observable
class ShowStore {
    var shows: [Show] = [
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
        shows.append(show)
    }

    func update(show: Show) {
        let index = shows.firstIndex { existing in
            existing.id == show.id
        }
        if let index {
            shows[index] = show
        }
    }

    static let preview = ShowStore()
}
