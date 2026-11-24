//
    //  Project: Encore
    //  File: ContentView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct ContentView: View {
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

    var body: some View {
        List(shows) { show in
            VStack(alignment: .leading) {
                Text(show.artistName)
                    .font(.headline)
                Text(show.venueName + ", " + show.city)
                    .foregroundStyle(.secondary)
                Text(show.date, style: .date)
                    .font(.caption)
                Text(show.status.rawValue)
                    .font(.caption)
                    .foregroundStyle(.tint)
            }
        }
    }
}

#Preview {
    ContentView()
}
