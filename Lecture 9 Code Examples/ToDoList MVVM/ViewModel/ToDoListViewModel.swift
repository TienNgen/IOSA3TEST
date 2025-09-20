//
//  ToDoListViewModel.swift
//  Test2
//
//  Created by Tom Huynh on 25/8/24.
//

import Foundation

final class ToDoListViewModel: ObservableObject {
    @Published var items: [ToDoItem] = []

    private let storageKey = "todo_items_v1"
    private let defaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.defaults = userDefaults
        loadItems()
    }

    // MARK: - Public actions (simple and explicit)

    func addItem(_ title: String) {
        let newItem = ToDoItem(title: title)
        items.append(newItem)
        saveItems()
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
        saveItems()
    }

    func toggleCompletion(for id: UUID) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].isCompleted.toggle()
        saveItems()
    }

    // MARK: - Persistence (UserDefaults + Codable)

    func loadItems() {
        guard let data = defaults.data(forKey: storageKey) else {
            // Start empty for simplicity (no seeding).
            items = []
            return
        }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        items = (try? decoder.decode([ToDoItem].self, from: data)) ?? []
    }

    private func saveItems() {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        if let data = try? encoder.encode(items) {
            defaults.set(data, forKey: storageKey)
        }
    }
}


