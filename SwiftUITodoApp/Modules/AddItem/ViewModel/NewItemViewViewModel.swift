//
//  NewItemViewModel.swift
//  SwiftUITodoApp
//
//  Created by Sundara Aadithyan D on 10/07/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class NewItemViewViewModel: ObservableObject {
    
    @Published var title = ""
    @Published var dueDate = Date()
    @Published var showAlert: Bool = false
    
    var errorMessage: String {
        if title.trimmingCharacters(in: .whitespaces).isEmpty {
            return "Item name cannot be empty"
        }
        
        if dueDate < Date().addingTimeInterval(-86400) {
            return "Due date must be in the future"
        }
        
        return "Fill in all the required fields"
    }
    
    private let itemId: String
    private let createdDate: TimeInterval
    
    let formType: ItemViewType
    
    init(formType: ItemViewType) {
        self.formType = formType
        
        switch formType {
        case .add:
            self.itemId = UUID().uuidString
            self.createdDate = Date().timeIntervalSince1970
            
        case .edit(let toDoListItem):
            self.itemId = toDoListItem.id
            self.title = toDoListItem.title
            self.dueDate = Date(timeIntervalSince1970: toDoListItem.dueDate)
            self.createdDate = toDoListItem.createdDate
        }
    }
    
    var navigationTitle: String {
        switch formType {
        case .add:
            return "Add Item"
        case .edit:
            return "Edit Item"
        }
    }
    
    func save() {
        guard canSave else {
            return
        }
        
        // Get Current user id
        guard let uid = Auth.auth().currentUser?.uid else {
            return
        }
        
        // Create model
        let item = ToDoListItem(
            id: itemId,
            title: title,
            dueDate: dueDate.timeIntervalSince1970,
            createdDate: createdDate,
            isDone: false
        )
        
        // Save model
        let db = Firestore.firestore()
        
        db.collection("users")
            .document(uid)
            .collection("todos")
            .document(item.id)
            .setData(item.asDictionary())
        
    }
    
    var canSave: Bool {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else {
            return false
        }
        
        guard dueDate >= Date().addingTimeInterval(-86400) else {
            return false
        }
        
        return true
    }
    
}
