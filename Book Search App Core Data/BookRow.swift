//
//  BookRow.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/7/26.
//

import Foundation
import SwiftUI

struct BookRow: View {
    let book: Book
    let isFavorite: Bool
    let action: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(book.title)
                Text(book.authors.joined(separator: ", "))
            }

            Spacer()

            Button(action: action) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
            }
        }
    }
}
