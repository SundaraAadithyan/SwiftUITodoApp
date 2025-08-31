//
//  TodoListView.swift
//  SwiftUITodoApp
//
//  Created by Sundara Aadithyan D on 10/07/25.
//

import FirebaseFirestore
import SwiftUI

struct TodoListView: View {
    
    @StateObject private var viewModel: TodoListViewViewModel
    @FirestoreQuery var items: [ToDoListItem]
    
    @State private var todoItem: String = ""
    
    private let userId: String
    
    init(userId: String) {
        self.userId = userId
        // users/<id>/tools/<entries>
        self._items = FirestoreQuery(
            collectionPath: "users/\(userId)/todos"
        )
        self._viewModel = StateObject(wrappedValue: TodoListViewViewModel(userId: userId))
    }
    
    @State private var selectedItem: ToDoListItem?
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(items.sorted(by: { $0.createdDate < $1.createdDate })) { item in
                        TodoListItemView(item: item)
                            .swipeActions {
                                Button {
                                    // Delete
                                    viewModel.delete(id: item.id)
                                } label: {
                                    Text("Delete")
                                }
                                .tint(Color.red)
                                
                                Button {
                                    // Edit
                                    selectedItem = item
                                } label: {
                                    Text("Edit")
                                }
                                .tint(Color.orange)
                            }
                    }
                    .listStyle(PlainListStyle())
                }
                
            }
            .toolbar {
                Button {
                    // Action
                    viewModel.showingNewItemView = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $viewModel.showingNewItemView) {
                AddEditItemForm(viewModel: NewItemViewViewModel(formType: .add), newItemPresented: $viewModel.showingNewItemView)
            }
            .sheet(item: $selectedItem) { item in
                AddEditItemForm(viewModel: NewItemViewViewModel(formType: .edit(item: item)), newItemPresented: $viewModel.showingNewItemView)
            }
        }
    }
}

#Preview {
    TodoListView(userId: "TZOxLBhftlO9JktuOO7PvlFfBQC2")
}
