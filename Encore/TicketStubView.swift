//
    //  Project: Encore
    //  File: TicketStubView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct TicketStubView: View {
    let show: Show
    let isPortrait: Bool

    var height: CGFloat {
        if isPortrait {
            640
        } else {
            360
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            Text("ADMIT ONE")
                .font(.caption)
                .bold()
                .tracking(4)
            Text(show.artistName)
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)
            Text("\(show.venueName), \(show.city)")
                .font(.title3)
                .multilineTextAlignment(.center)
            Text(show.date, style: .date)
                .font(.headline)
            if show.rating > 0 {
                StarRatingView(rating: .constant(show.rating))
            }
            Text("Logged with Encore")
                .font(.caption)
        }
        .foregroundStyle(.white)
        .padding(24)
        .frame(width: 360, height: height)
        .background(.indigo.gradient)
    }
}

#Preview {
    TicketStubView(show: ShowStore.preview.shows[0], isPortrait: false)
}
