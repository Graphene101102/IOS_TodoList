//
//  LoginView.swift
//  TodoList
//
//  Created by Hoàng Nguyễn Quag Việt on 13/11/25.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewmodel = LoginViewViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                //header
                HeaderView(title: "To Do List", subtitle: "Get things done", angle: 15, background: .red)
                
                //login form
                Form {
                    if !viewmodel.errorMessage.isEmpty{
                        Text(viewmodel.errorMessage)
                            .foregroundColor(.red)
                    }
                    
                    TextField("Email Address", text: $viewmodel.email)
                        .textFieldStyle(DefaultTextFieldStyle())
                        .autocorrectionDisabled()
                        .autocapitalization(.none)
                    
                    SecureField("paddword", text: $viewmodel.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                    
                    TLButton(title: "Login", background: .blue) {
                        viewmodel.login()
                    }
                    .padding()
                }
                
                //register
                VStack {
                    Text("New around here?")
                    NavigationLink("Create An Account",
                                   destination: RegisterView())
                }
                .padding(.bottom, 30)
                Spacer()
            }
        }
    }
}

#Preview {
    LoginView()
}
