//
//  LoginView.swift
//  SwiftUITodoApp
//
//  Created by Sundara Aadithyan D on 10/07/25.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject private var viewModel = LoginViewViewModel()
    
    var body: some View {
        
        NavigationStack {
            VStack {
                // Header
                HeaderView(title: "Todo List", subtitle: "Get Things Done", angle: 15, background: .pink)
                
                // Login Form
                
                VStack {
                    
                    Form {
                        if !viewModel.errorMessage.isEmpty {
                            Text(viewModel.errorMessage)
                                .foregroundStyle(Color.red)
                        }
                        
                        TextField("Email address", text: $viewModel.email)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                        
                        SecureField("Password", text: $viewModel.password)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                        
                        TLButton(title: "Log in",
                                 background: .blue
                        ) { 
                            // Attempt Login
                            viewModel.login()
                        }

                    }
                    .offset(y: -50)
                }
                
                // Create Account
                VStack {
                    Text("New around here?")
                    NavigationLink("Create an account", destination: RegisterView())
                }
                .padding(.bottom, 50)
                
                Spacer()
            }  
            .frame(maxWidth: .infinity)
        }
        
    }
}

#Preview {
    LoginView()
}
