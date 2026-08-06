//
        //
    //  Project: ImageCache
    //  File: AvatarView.swift
    //  Created by Noah Carpenter
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //



import SwiftUI

struct AvatarView: View {
    let url: URL?

    @State private var image: Image?
    @State private var failed = false
    var body: some View {
        ZStack{
            if let image {
                image.resizable().scaledToFill()

            } else if failed {
                Image(systemName: "person.crop.circle.badge.exclam")
            } else {
                ProgressView()
            }
        }
        .frame(width: 44, height: 44)
        .clipShape(Circle())
        // `.task(id: url)` re-runs whenever `url` changes and auto-cancels
        // the previous load, so a recycled row never shows a stale avatar.
        .task(id: url){
            guard let url else { return }
            image = await ImageCache.shared.image(for: url)
            failed = image == nil
        }
    }
}
