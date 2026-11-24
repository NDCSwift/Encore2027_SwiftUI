//
    //  Project: Encore
    //  File: Show.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    

import Foundation

struct Show: Identifiable, Hashable {
    let id = UUID()
    var artistName: String
    var venueName: String
    var city: String
    var status: Status
    var date: Date

    enum Status: String {
        case attended = "Attended"
        case upcoming = "Upcoming"
    }
}
