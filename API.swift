//
//  API.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import Foundation

protocol ArticleProvider {
    func search(_ query: String, rows: Int) async throws -> [Article]
}

struct CrossrefProvider: ArticleProvider {
    func search(_ query: String, rows: Int = 20) async throws -> [Article] {
        let q = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let url = URL(string: "https://api.crossref.org/works?query=\(q)&rows=\(rows)")!

        var req = URLRequest(url: url)
        // Good citizenship: include a contact in UA
        req.setValue("ScholarApp/1.0 (mailto:you@example.com)", forHTTPHeaderField: "User-Agent")

        let (data, resp) = try await URLSession.shared.data(for: req)
        guard (resp as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }

        let decoded = try JSONDecoder().decode(CrossrefEnvelope.self, from: data)
        return decoded.message.items.map { w in
            let title = (w.title?.first).flatMap { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
                        ?? "Untitled"
            let authors = (w.author ?? []).map { [$0.given, $0.family].compactMap{$0}.joined(separator: " ") }
            let year = w.issued?.dateParts.first?.first
            return Article(
                doi: w.DOI,
                title: title,
                authors: authors,
                journal: w.containerTitle?.first,
                year: year,
                url: w.URL
            )
        }
    }
}
