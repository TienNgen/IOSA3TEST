//
//  BookReaderApp.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/25.
//

import SwiftUI


@main
struct BookReaderApp: App {
    @StateObject private var library = Library()

    var body: some Scene {
        WindowGroup {
            
            // Inject once at the root
            LibraryView()
                .environmentObject(library)
            
        }
    }
}


