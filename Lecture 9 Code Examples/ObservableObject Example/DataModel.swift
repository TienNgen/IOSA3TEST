//
//  DataModel.swift
//  Lecture 9 Code Examples
//
//  Created by Tom Huynh on 26/8/24.
//

import Foundation

class DataModel: ObservableObject {
    @Published var name = "Some Name"
    @Published var isEnabled = false
}


