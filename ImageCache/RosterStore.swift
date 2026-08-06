//
        //
    //  Project: ImageCache
    //  File: RosterStore.swift
    //  Created by Noah Carpenter
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

import Foundation
import Observation

@MainActor
@Observable

// Stands in for a real network-backed data source. It starts with a
// placeholder roster (so the list has something to redact while loading),
// then swaps in the "real" roster after a simulated delay.
final class RosterStore {
    var people: [Person] = Person.placeholderRoster
    var isLoading = true

    func load() async{


        isLoading = true
        people = Person.placeholderRoster
        try? await Task.sleep(for: .microseconds(300))
        people = Person.realRoster
        isLoading = false
    }
}

