//
        //
    //  Project: ImageCache
    //  File: ContentView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    import SwiftUI

struct ContentView: View {
    @State private var store = RosterStore()
    
    var body: some View {
        NavigationStack {
            List(store.people) { person in
                RosterCardView(person: person, isLoading: store.isLoading)
            }
            .navigationTitle("Roster")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task { await store.load() }
                    } label: {
                        Label("Reload", systemImage: "arrow.clockwise")
                    }
                }
            }
            .task {
                await store.load()
            }
        }
    }
}

#Preview {
    ContentView()
}
