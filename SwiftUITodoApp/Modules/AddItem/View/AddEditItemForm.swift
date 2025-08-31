//
//  NewItemView.swift
//  SwiftUITodoApp
//
//  Created by Sundara Aadithyan D on 10/07/25.
//

import SwiftUI

enum ItemViewType {
    case add
    case edit(item: ToDoListItem)
}

struct AddEditItemForm: View {
    
    @StateObject private var viewModel: NewItemViewViewModel
//    @Binding var isPresented: Bool
    
    @Environment(\.dismiss) private var dismiss
    
    init(viewModel: NewItemViewViewModel, newItemPresented: Binding<Bool>) {
//        self._isPresented = newItemPresented
        self._viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        VStack {
            Text(viewModel.navigationTitle)
                .font(.system(size: 32))
                .bold()
                .padding(.top, 100)
            
            Form {
                // Title
                TextField("Title", text: $viewModel.title)
                    .textFieldStyle(DefaultTextFieldStyle())
                
                // Due Date
                DatePicker("Due Date", selection: $viewModel.dueDate)
                    .datePickerStyle(GraphicalDatePickerStyle())
                
                // Button
                TLButton(title: "Save",
                         background: .pink) {
                    if viewModel.canSave {
                        viewModel.save()
//                        isPresented = false
                        dismiss()
                    } else {
                        viewModel.showAlert = true
                    }
                }
                         .padding()
                
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(
                    title: Text("Error"),
                    message: Text(viewModel.errorMessage)
                )
            }
        }
    }
}

#Preview {
    AddEditItemForm(viewModel: NewItemViewViewModel(formType: .add), newItemPresented: Binding(get: {
        return true
    }, set: { _ in
        
    }))
}
