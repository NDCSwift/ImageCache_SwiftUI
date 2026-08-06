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

// Actor, not a class + lock: the compiler enforces that `cache` and
// `inFlight` are only ever touched serially, so no manual synchronization
// is needed to make this safe for concurrent callers.
actor ImageCache {
    static let shared = ImageCache()
    private var cache: [URL: Image] = [:]
    // Tracks downloads that are currently in progress, keyed by URL, so
    // simultaneous requests for the same image can share one network call.
    private var inFlight: [URL: Task<Image?, Never>] = [:]

    func image(for url: URL) async -> Image? {
        if let cached = cache[url]{
            return cached
        }

        // Another caller already kicked off this exact URL — await its
        // result instead of starting a second, redundant download.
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
        // Clear the in-flight marker once the download settles (success or
        // failure) so a later request for this URL can retry cleanly.
        inFlight[url] = nil
        if let result {
            cache[url] = result
        }
        return result
    }
}
