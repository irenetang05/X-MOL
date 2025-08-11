//
//  ArticleStore.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import Foundation

@MainActor
final class ArticleStore: ObservableObject {
    @Published var query: String = ""
    @Published var isLoading = false
    @Published var results: [Article] = []
    @Published var saved: [Article] = []

    private let provider: ArticleProvider
    private let savedKey = "SavedArticles_v1"

    init(provider: ArticleProvider) {
        self.provider = provider
        loadSaved()
    }

    func search() async {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { results = []; return }
        isLoading = true
        defer { isLoading = false }
        do {
            results = try await provider.search(q, rows: 25)
        } catch {
            results = []
            print("Search error:", error.localizedDescription)
        }
    }

    func toggleSave(_ article: Article) {
        if let idx = saved.firstIndex(of: article) {
            saved.remove(at: idx)
        } else {
            saved.insert(article, at: 0)
        }
        persistSaved()
    }

    func isSaved(_ article: Article) -> Bool {
        saved.contains(article)
    }

    private func persistSaved() {
        do {
            let data = try JSONEncoder().encode(saved)
            UserDefaults.standard.set(data, forKey: savedKey)
        } catch { print("Persist error:", error) }
    }

    private func loadSaved() {
        guard let data = UserDefaults.standard.data(forKey: savedKey) else { return }
        do { saved = try JSONDecoder().decode([Article].self, from: data) }
        catch { print("Load saved error:", error) }
    }
}
