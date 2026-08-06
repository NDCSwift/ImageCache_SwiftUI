//
        //
    //  Project: ImageCache
    //  File: RosterCardView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    

import SwiftUI

struct RosterCardView: View {
    let person: Person
    let isLoading: Bool
    var body: some View {
        HStack(spacing: 12){
            AvatarView(url: person.avatarURL)
            VStack{
                Text(person.name)
                    .font(.headline)
                Text(person.role)
                    .font(.subheadline)
            }
            Spacer()
        }
        .redacted(reason: isLoading ? .placeholder : [])
    }
}

#Preview {
    RosterCardView(person: Person(id: UUID(), name: "Hello", role: "Role", avatarURL: URL(string: "https://picsum.photos/200/300")), isLoading: true)
}
