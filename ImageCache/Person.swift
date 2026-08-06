//
        //
    //  Project: ImageCache
    //  File: Person.swift
    //  Created by Noah Carpenter
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //


import Foundation

struct Person: Identifiable, Sendable {
    let id: UUID
    let name: String
    let role: String
    let avatarURL: URL?
}

extension Person{
    // No avatarURL on purpose — these rows are only ever shown redacted,
    // so there's nothing worth fetching an image for yet.
    static let placeholderRoster: [Person] = (1...6).map { i in

    Person(id: UUID(), name: "Placeholder Bob", role: "Placeholder Role", avatarURL: nil)
    }

    // Two entries reuse the same "roster-" seed prefix style deliberately —
    // picsum.photos seeds are just cache-busting keys, not real user IDs.
    static let realRoster: [Person] = [
        Person(id: UUID(), name: "Priya Natarajan", role: "iOS Dev", avatarURL: URL(string: "https://picsum.photos/seed/roster-priya/200")),
        Person(id: UUID(), name: "Marcus Webb", role: "iOS Engineer", avatarURL: URL(string: "https://picsum.photos/seed/roster-marcus/200")),
        Person(id: UUID(), name: "Noah KnowsBest", role: "iOS Guru", avatarURL: URL(string: "https://picsum.photos/seed/roster-noah/200")),
        Person(id: UUID(), name: "Bobby Bobberson", role: "Craft Services", avatarURL: URL(string: "https://picsum.photos/seed/roster-Bobby/200")),
        Person(id: UUID(), name: "Henry Henerison", role: "Idk his role", avatarURL: URL(string: "https://picsum.photos/seed/roster-Henry/200")),
        Person(id: UUID(), name: "LaLisa BP", role: "Entertainment", avatarURL: URL(string: "https://picsum.photos/seed/roster-lalisa/200")),

    ]
    }
