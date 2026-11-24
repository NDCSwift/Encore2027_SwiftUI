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
    let shows: [Show] = [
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

    static let preview = ShowStore()
}
