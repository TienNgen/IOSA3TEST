//
//  LibraryView.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/25.
//

import SwiftUI

struct LibraryView: View {
    @EnvironmentObject var library: Library

    var body: some View {
        List(library.books, id: \.self) { book in
            Text(book)
        }
        .navigationTitle("Library")
    }
}




// Previews also need the environment object
#Preview {
    LibraryView()
        .environmentObject(Library())
}



