//
//  RegistraterView.swift
//  SwiftUITodoApp
//
//  Created by Sundara Aadithyan D on 10/07/25.
//

import SwiftUI

struct RegisterView: View {
    
    @StateObject private var viewModel = RegisterViewViewModel()
    
    var body: some View {
        // header
        NavigationStack {
            VStack {
                HeaderView(title: "Register",
                           subtitle: "Start Organizing Things",
                           angle: -15,
                           background: .orange)
                
                Form {
                    TextField("Full Name", text: $viewModel.name)
                        .textFieldStyle(DefaultTextFieldStyle())
                        .autocorrectionDisabled()
                    
                    TextField("Email Address", text: $viewModel.email)
                        .textFieldStyle(DefaultTextFieldStyle())
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    
                    SecureField("Password", text: $viewModel.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                    
                    TLButton(title: "Create Account",
                             background: .green
                    ) { 
                        // Attempt registration
                        viewModel.register()
                    }
                    .padding()
                }
                .offset(y: -50)
                
                Spacer()
            }
        }
    }
}

#Preview {
    RegisterView()
}
