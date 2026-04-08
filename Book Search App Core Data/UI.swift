//
//  UI.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/7/26.
//

import Foundation
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SearchView()
                .tabItem { Text("Search") }

            FavoritesView()
                .tabItem { Text("Favorites") }
        }
    }
}
