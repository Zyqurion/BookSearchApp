//
//  APIService.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/5/26.
//

import Foundation
import SwiftUI

// Matches the top-level JSON returned by Open Library
struct APIResponse: Codable {
    let docs: [APIBook]
}

// Matches each book item in "docs"
struct APIBook: Codable {
    let key: String
    let title: String
    let author_name: [String]?
    let publisher: [String]?
}

// Converts APIBook to your app's Book model
extension APIBook {
    func toBook() -> Book {
        Book(
            id: key,
            title: title,
            authors: author_name ?? [],
            publisher: publisher?.first,
            coverURL: nil,
            description: nil
        )
    }
}
class APIService {
    func searchBooks(query: String) async throws -> [Book] {
        let urlString = "https://openlibrary.org/search.json?q=\(query)"
        guard let url = URL(string: urlString) else { return [] }

        let (data, _) = try await URLSession.shared.data(from: url)

        let decoded = try JSONDecoder().decode(APIResponse.self, from: data)
        return decoded.docs.map { $0.toBook() }
    }
}
