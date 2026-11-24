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
    var body: some View {
        TabView {
            Tab("Attended", systemImage: "checkmark.circle") {
                ShowListView(status: .attended)
            }
            Tab("Upcoming", systemImage: "calendar") {
                ShowListView(status: .upcoming)
            }
            Tab("Stats", systemImage: "chart.bar") {
                Text("Your stats will live here")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(ShowStore.preview)
}
