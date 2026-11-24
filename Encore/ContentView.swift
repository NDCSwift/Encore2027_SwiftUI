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
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    var body: some View {
        if hasSeenOnboarding {
            TabView {
                Tab("Attended", systemImage: "checkmark.circle") {
                    ShowListView(status: .attended)
                }
                Tab("Upcoming", systemImage: "calendar") {
                    ShowListView(status: .upcoming)
                }
                Tab("Stats", systemImage: "chart.bar") {
                    StatsView()
                }
            }
        } else {
            OnboardingView(hasSeenOnboarding: $hasSeenOnboarding)
        }
    }
}

#Preview {
    ContentView()
        .environment(ShowStore.preview)
}
