//
//  FavoritesView.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/7/26.
//

import Foundation
import SwiftUI

struct FavoritesView: View {
    @StateObject var vm = FavoritesViewModel()

    var body: some View {
        List(vm.favorites) { book in
            Text(book.title)
        }
        .onAppear {
            vm.loadFavorites()
        }
    }
}
