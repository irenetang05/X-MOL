//
//  X_MOLApp.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import SwiftUI

@main
struct X_MOLApp: App {
    @StateObject private var store = ArticleStore(provider: CrossrefProvider())

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
