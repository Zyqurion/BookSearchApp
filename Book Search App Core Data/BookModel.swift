//
//  ContentView.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/5/26.
//

import SwiftUI

struct Book: Identifiable, Codable {
    let id: String
    let title: String
    let authors: [String]
    let publisher: String?
    let coverURL: String?
    let description: String?
}
