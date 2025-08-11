//
//  SavedView.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import SwiftUI

struct SavedView: View {
    @EnvironmentObject var store: ArticleStore

    var body: some View {
        NavigationStack {
            if store.saved.isEmpty {
                ContentUnavailableView("No saved papers",
                                       systemImage: "bookmark",
                                       description: Text("Save from Search to keep papers here."))
                    .navigationTitle("Saved")
            } else {
                List {
                    ForEach(store.saved) { a in
                        NavigationLink {
                            ArticleDetailView(article: a)
                        } label: {
                            ArticleRow(article: a, isSaved: true)
                        }
                    }
                    .onDelete { indexSet in
                        indexSet.map { store.saved[$0] }.forEach { store.toggleSave($0) }
                    }
                }
                .navigationTitle("Saved")
                .toolbar { EditButton() }
            }
        }
    }
}
