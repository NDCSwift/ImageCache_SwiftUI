//
        //
    //  Project: ImageCache
    //  File: ImageCache.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    
import SwiftUI
import UIKit

actor ImageCache {
    static let shared = ImageCache()
    private var cache: [URL: Image] = [:]
    private var inFlight: [URL: Task<Image?, Never>] = [:]
    
    func image(for url: URL) async -> Image? {
        if let cached = cache[url]{
            return cached
        }
        
        if let running = inFlight[url] {
            return await running.value
        }
        let task = Task<Image?, Never> {
            guard let (data, _) = try? await URLSession.shared.data(from: url),
                  let uiImage = UIImage(data: data) else { return nil }
            return Image(uiImage: uiImage)
        }
        
        inFlight[url] = task
        
        let result = await task.value
        inFlight[url] = nil
        if let result {
            cache[url] = result
        }
        return result
    }
}
