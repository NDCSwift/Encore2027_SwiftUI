//
    //  Project: Encore
    //  File: OnboardingView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

struct OnboardingView: View {
    @Binding var hasSeenOnboarding: Bool

    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            Image(systemName: "music.mic")
                .font(.system(size: 72))
                .foregroundStyle(.tint)
                .accessibilityHidden(true)
            Text("Welcome to Encore")
                .font(.largeTitle)
                .bold()
            VStack(alignment: .leading, spacing: 16) {
                Label("Log the shows you've been to", systemImage: "checkmark.circle")
                Label("Count down to the ones coming up", systemImage: "calendar")
                Label("Watch your stats add up", systemImage: "chart.bar")
            }
            .font(.title3)
            Spacer()
            Button("Get Started") {
                hasSeenOnboarding = true
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }
}

#Preview {
    OnboardingView(hasSeenOnboarding: .constant(false))
}
