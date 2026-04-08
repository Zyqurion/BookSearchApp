//
//  FavoritesViewModel.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/7/26.
//

import Foundation
import SwiftUI



class FavoritesViewModel: ObservableObject {
    @Published var favorites: [Book] = []

    private let coreDataManager = CoreDataManager.shared

    init() {
        loadFavorites()
    }

    // Load favorites from Core Data
    func loadFavorites() {
        favorites = coreDataManager.fetchBooks()
    }

    // Toggle favorite status
    func toggleFavorite(book: Book) {
        if isFavorite(book) {
            coreDataManager.deleteBook(book)
        } else {
            coreDataManager.saveBook(book)
        }
        loadFavorites()  // refresh the list
    }

    // Check if a book is already favorited
    func isFavorite(_ book: Book) -> Bool {
        favorites.contains { $0.id == book.id }
    }
}
