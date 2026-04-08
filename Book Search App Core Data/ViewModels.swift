//
//  ViewModels.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/7/26.
//

import Foundation
import SwiftUI

class SearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiService = APIService()

    func search() {
        Task {
            isLoading = true
            do {
                books = try await apiService.searchBooks(query: query)
            } catch {
                errorMessage = "Failed to fetch books"
            }
            isLoading = false
        }
    }
}
