//
    //  Project: Encore
    //  File: StatsView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct StatsView: View {
    @Environment(ShowStore.self) private var store

    var attendedShows: [Show] {
        store.filteredShows(status: .attended)
    }

    var averageRating: String {
        var total = 0
        var ratedCount = 0
        for show in attendedShows {
            if show.rating > 0 {
                total += show.rating
                ratedCount += 1
            }
        }
        if ratedCount == 0 {
            return "No ratings yet"
        }
        let average = Double(total) / Double(ratedCount)
        return "\(average.formatted(.number.precision(.fractionLength(1)))) out of 5"
    }

    var body: some View {
        NavigationStack {
            Group {
                if attendedShows.isEmpty {
                    ContentUnavailableView(
                        "No Stats Yet",
                        systemImage: "chart.bar",
                        description: Text("Mark a show attended and your stats start here.")
                    )
                } else {
                    List {
                        LabeledContent("Shows attended", value: "\(attendedShows.count)")
                        LabeledContent("Upcoming", value: "\(store.filteredShows(status: .upcoming).count)")
                        LabeledContent("Average rating", value: averageRating)
                    }
                }
            }
            .navigationTitle("Stats")
        }
    }
}

#Preview {
    StatsView()
        .environment(ShowStore.preview)
}
