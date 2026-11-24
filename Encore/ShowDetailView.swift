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
    let show: Show

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            switch show.status {
            case .attended:
                Label(show.status.rawValue, systemImage: "checkmark.seal.fill")
                    .foregroundStyle(.green)
            case .upcoming:
                Label(show.status.rawValue, systemImage: "calendar")
                    .foregroundStyle(.orange)
            }
            Text("\(show.venueName), \(show.city)")
                .font(.title3)
            Text(show.date, style: .date)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .navigationTitle(show.artistName)
    }
}
