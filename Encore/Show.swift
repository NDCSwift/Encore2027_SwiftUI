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

    var daysUntil: Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date.now)
        let showDay = calendar.startOfDay(for: date)
        let components = calendar.dateComponents([.day], from: today, to: showDay)
        if let days = components.day {
            return days
        }
        return 0
    }

    var countdown: String {
        if daysUntil == 0 {
            "Today"
        } else if daysUntil == 1 {
            "Tomorrow"
        } else if daysUntil < 0 {
            "Already happened"
        } else {
            "in \(daysUntil) days"
        }
    }

    enum Status: String, Codable {
        case attended = "Attended"
        case upcoming = "Upcoming"
    }
}
