//
    //  Project: Encore
    //  File: EncoreApp.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import SwiftUI

@main
struct EncoreApp: App {
    @State private var store = ShowStore(inMemory: false)

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
