//
//  FavoritesViewModel.swift
//  Book Search App Core Data
//
//  Created by Zy Burris on 4/7/26.
//

import Foundation
import SwiftUI
import CoreData



class CoreDataManager {
    static let shared = CoreDataManager()  // singleton for easy access

    var container = NSPersistentContainer(name: "BookDataModel")

    private init() {
        container = NSPersistentContainer(name: "BookModel") // must match your .xcdatamodeld file
        container.loadPersistentStores { _, error in
            if let error = error {
                print("Error loading Core Data: \(error)")
            }
        }
    }

    // Save a Book as BookEntity
    func saveBook(_ book: Book) {
        let context = container.viewContext
        let entity = NSEntityDescription.insertNewObject(forEntityName: "BookEntity", into: context) as! BookEntity

        entity.id = book.id
        entity.title = book.title
        entity.publisher = book.publisher
        entity.coverURL = book.coverURL
        entity.authors = book.authors as NSObject  // if you used Transformable for authors
        entity.bookDescription = book.description // optional: rename "description" to "bookDescription" in Core Data to avoid keyword conflict

        do {
            try context.save()
        } catch {
            print("Error saving book: \(error)")
        }
    }

    // Fetch all favorite books
    func fetchBooks() -> [Book] {
        let context = container.viewContext
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()

        do {
            let results = try context.fetch(request)
            return results.map { entity in
                
                let authorsArray = entity.authors as? [String] ?? []

                return Book(
                    id: entity.id ?? "",
                    title: entity.title ?? "",
                    authors: authorsArray,
                    publisher: entity.publisher,
                    coverURL: entity.coverURL,
                    description: entity.bookDescription
                )
            }
        } catch {
            print("Error fetching books: \(error)")
            return []
        }
    }

    // Delete a book by id
    func deleteBook(_ book: Book) {
        let context = container.viewContext
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", book.id)

        do {
            let results = try context.fetch(request)
            if let objectToDelete = results.first {
                context.delete(objectToDelete)
                try context.save()
            }
        } catch {
            print("Error deleting book: \(error)")
        }
    }
}
