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
    let opened: Show
    @Environment(ShowStore.self) private var store
    @State private var isEditing = false
    @State private var isMarkingAttended = false

    var show: Show {
        if let latest = store.find(id: opened.id) {
            latest
        } else {
            opened
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            switch show.status {
            case .attended:
                Label(show.status.rawValue, systemImage: "checkmark.seal.fill")
                    .foregroundStyle(.green)
                if show.rating > 0 {
                    StarRatingView(rating: .constant(show.rating))
                        .allowsHitTesting(false)
                }
            case .upcoming:
                Label(show.status.rawValue, systemImage: "calendar")
                    .foregroundStyle(.orange)
                Button("Mark Attended") {
                    isMarkingAttended = true
                }
                .buttonStyle(.borderedProminent)
            }
            Text("\(show.venueName), \(show.city)")
                .font(.title3)
            Text(show.date, style: .date)
                .foregroundStyle(.secondary)
            if let notes = show.notes {
                Text(notes)
            }
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .navigationTitle(show.artistName)
        .toolbar {
            Button("Edit") {
                isEditing = true
            }
        }
        .sheet(isPresented: $isEditing) {
            ShowFormView(show: show, isPresented: $isEditing)
        }
        .sheet(isPresented: $isMarkingAttended) {
            MarkAttendedView(show: show, isPresented: $isMarkingAttended)
        }
    }
}

#Preview {
    NavigationStack {
        ShowDetailView(opened: ShowStore.preview.shows[0])
    }
    .environment(ShowStore.preview)
}
