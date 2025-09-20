//
//  ToDoItem.swift
//  Test2
//
//  Created by Tom Huynh on 25/8/24.
//

import Foundation

struct ToDoItem: Identifiable, Codable {
    var id: UUID
    var title: String
    var isCompleted: Bool
    var dueDate: Date?

    init(id: UUID = UUID(), title: String, isCompleted: Bool = false, dueDate: Date? = nil) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.dueDate = dueDate
    }
}
