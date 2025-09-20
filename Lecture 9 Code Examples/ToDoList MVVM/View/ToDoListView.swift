//
//  ToDoListView.swift
//  Test2
//
//  Created by Tom Huynh on 25/8/24.
//

import SwiftUI

struct ToDoListView: View {
    @StateObject private var viewModel = ToDoListViewModel()
    @State private var showAddSheet = false
    @State private var newTitle = ""

    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.items) { item in
                    HStack {
                        Text(item.title)
                        Spacer()
                        Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(item.isCompleted ? .green : .secondary)
                    }
                    .contentShape(Rectangle()) // so taps register on the whole row
                    .onTapGesture {
                        viewModel.toggleCompletion(for: item.id)
                    }
                }
                .onDelete(perform: viewModel.deleteItem) // swipe-left to delete
            }
            .navigationTitle("To-Do List")
            .toolbar {
                // Removed EditButton and onMove (no reordering)
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add Item")
                }
            }
            .sheet(isPresented: $showAddSheet) {
                NavigationView {
                    Form {
                        Section(header: Text("New To-Do")) {
                            TextField("What do you need to do?", text: $newTitle)
                                .autocapitalization(.sentences)
                                .submitLabel(.done)
                                .onSubmit(addItem)
                        }
                    }
                    .navigationTitle("Add Item")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") { dismissAdd() }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Add") { addItem() }
                                .disabled(newTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                    }
                }
            }
        }
    }

    private func addItem() {
        let trimmed = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        viewModel.addItem(trimmed)
        dismissAdd()
    }

    private func dismissAdd() {
        newTitle = ""
        showAddSheet = false
    }
}

#Preview {
    ToDoListView()
}

