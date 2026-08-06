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
        URLProtocol.registerClass(NetworkSpy.self)
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
