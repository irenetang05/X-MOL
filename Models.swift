//
//  Models.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import Foundation

struct Article: Identifiable, Codable, Hashable {
    // Prefer DOI as ID; fall back to title
    var id: String { doi ?? title }

    let doi: String?
    let title: String
    let authors: [String]
    let journal: String?
    let year: Int?
    let url: String?
}

// MARK: - Crossref wire models

struct CrossrefEnvelope: Decodable { let message: CrossrefMessage }
struct CrossrefMessage: Decodable { let items: [CrossrefWork] }

struct CrossrefWork: Decodable {
    let DOI: String?
    let title: [String]?
    let author: [CrossrefAuthor]?
    let containerTitle: [String]?
    let issued: CrossrefIssued?
    let URL: String?

    enum CodingKeys: String, CodingKey {
        case DOI, title, author, URL
        case containerTitle = "container-title"
        case issued
    }
}
struct CrossrefAuthor: Decodable { let given: String?; let family: String? }
struct CrossrefIssued: Decodable {
    let dateParts: [[Int]]
    enum CodingKeys: String, CodingKey { case dateParts = "date-parts" }
}
