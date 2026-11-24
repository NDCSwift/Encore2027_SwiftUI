//
    //  Project: Encore
    //  File: MarkAttendedView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct MarkAttendedView: View {
    let show: Show
    @Binding var isPresented: Bool
    @Environment(ShowStore.self) private var store
    @State private var rating = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("How was \(show.artistName)?")
                    .font(.title2)
                StarRatingView(rating: $rating)
            }
            .navigationTitle("Mark Attended")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        store.markAttended(show: show, rating: rating)
                        isPresented = false
                    }
                    .disabled(rating == 0)
                }
            }
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    MarkAttendedView(show: ShowStore.preview.shows[2], isPresented: .constant(true))
        .environment(ShowStore.preview)
}
