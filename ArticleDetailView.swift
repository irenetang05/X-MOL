//
//  ArticleDetailView.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import SwiftUI

struct ArticleDetailView: View {
    @EnvironmentObject var store: ArticleStore
    let article: Article

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(article.title).font(.title3).bold()
                if !article.authors.isEmpty {
                    Text(article.authors.joined(separator: ", "))
                        .foregroundStyle(.secondary)
                }
                if let j = article.journal { Text(j).font(.subheadline) }
                if let y = article.year { Text("Year: \(y)") }

                if let link = article.url, let url = URL(string: link) {
                    Link("Open Publisher / Full Text", destination: url)
                        .font(.body.weight(.semibold))
                }

                if let doi = article.doi {
                    Text("DOI: \(doi)").font(.footnote).foregroundStyle(.secondary)
                }

                Spacer(minLength: 10)
                Button(store.isSaved(article) ? "Remove from Saved" : "Save Article") {
                    store.toggleSave(article)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle("Details")
        .toolbar {
            if let link = article.url, let url = URL(string: link) {
                ShareLink(item: url)
            }
        }
    }
}
