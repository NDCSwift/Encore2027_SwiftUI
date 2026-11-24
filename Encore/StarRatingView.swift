//
    //  Project: Encore
    //  File: StarRatingView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct StarRatingView: View {
    @Binding var rating: Int

    var body: some View {
        HStack {
            ForEach(1...5, id: \.self) { star in
                Button {
                    rating = star
                } label: {
                    if star <= rating {
                        Image(systemName: "star.fill")
                    } else {
                        Image(systemName: "star")
                    }
                }
            }
        }
        .buttonStyle(.plain)
        .font(.largeTitle)
        .foregroundStyle(.yellow)
    }
}

#Preview {
    StarRatingView(rating: .constant(3))
}
