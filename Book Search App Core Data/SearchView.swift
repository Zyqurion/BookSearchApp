//
//  SearchView.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/7/26.
//

import Foundation
import SwiftUI

struct SearchView: View {
    @StateObject var vm = SearchViewModel()
    @StateObject var favVM = FavoritesViewModel()

    var body: some View {
        VStack {
            TextField("Search books...", text: $vm.query)

            Button("Search") {
                vm.search()
            }

            List(vm.books) { book in
                BookRow(book: book, isFavorite: favVM.isFavorite(book)) {
                    favVM.toggleFavorite(book: book)
                }
            }
        }
    }
}
