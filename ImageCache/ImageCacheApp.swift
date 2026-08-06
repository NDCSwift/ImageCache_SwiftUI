//
        //
    //  Project: ImageCache
    //  File: ImageCacheApp.swift
    //  Created by Noah Carpenter
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //



import SwiftUI

@main
struct ImageCacheApp: App {
    init() {
        // Registered at launch so every request the app makes (including
        // ones fired from ImageCache) is visible to NetworkSpy for logging.
        URLProtocol.registerClass(NetworkSpy.self)
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
