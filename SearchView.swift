//
//  SearchView.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import SwiftUI

struct SearchView: View {
    @EnvironmentObject var store: ArticleStore

    var body: some View {
        NavigationStack {
            VStack(spacing: 10) {
                HStack {
                    TextField("Search papers (title, author, DOI)…", text: $store.query)
                        .textFieldStyle(.roundedBorder)
                        .submitLabel(.search)
                        .onSubmit { Task { await store.search() } }

                    Button {
                        Task { await store.search() }
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(store.query.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding(.horizontal)

                if store.isLoading {
                    ProgressView().padding(.top, 12)
                }

                List(store.results) { a in
                    NavigationLink {
                        ArticleDetailView(article: a)
                    } label: {
                        ArticleRow(article: a, isSaved: store.isSaved(a))
                    }
                    .swipeActions(edge: .trailing) {
                        Button(store.isSaved(a) ? "Unsave" : "Save") {
                            store.toggleSave(a)
                        }.tint(.orange)
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("Search")
        }
    }
}

struct ArticleRow: View {
    let article: Article
    let isSaved: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top) {
                Text(article.title).font(.headline).lineLimit(2)
                if isSaved { Image(systemName: "bookmark.fill") }
            }
            if !article.authors.isEmpty {
                Text(article.authors.joined(separator: ", "))
                    .font(.subheadline).foregroundStyle(.secondary)
            }
            HStack(spacing: 8) {
                if let j = article.journal { Text(j) }
                if let y = article.year { Text(String(y)) }
            }
            .font(.caption).foregroundStyle(.secondary)
        }
    }
}
