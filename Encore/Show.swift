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
import SwiftData

@Model
final class Show {
    var id = UUID()
    var artistName: String
    var venueName: String
    var city: String
    var status: Status
    var date: Date
    var notes: String?
    var rating = 0
    var createdAt = Date.now
    var setlist: [String] = []
    @Attribute(.externalStorage) var photo: Data?

    init(artistName: String, venueName: String, city: String, status: Status, date: Date) {
        self.artistName = artistName
        self.venueName = venueName
        self.city = city
        self.status = status
        self.date = date
    }

    enum Status: String, Codable {
        case attended = "Attended"
        case upcoming = "Upcoming"
    }
}
