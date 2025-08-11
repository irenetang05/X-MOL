//
//  ContentView.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SearchView()
                .tabItem { Label("Search", systemImage: "magnifyingglass") }

            SavedView()
                .tabItem { Label("Saved", systemImage: "bookmark") }
            AccountView() // NEW: third tab
                            .tabItem { Label("Account", systemImage: "person.crop.circle") }
        }
    }
}
