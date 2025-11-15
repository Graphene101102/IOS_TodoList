//
//  RegisterView.swift
//  TodoList
//
//  Created by Hoàng Nguyễn Quag Việt on 13/11/25.
//

import SwiftUI

struct RegisterView: View {
    @StateObject var viewmodel = RegisterViewViewModel()
    
    
    var body: some View {
        VStack {
            //header
            HeaderView(title: "Register", subtitle: "Start organizing todos", angle: -15, background: .orange)
                .offset(y: -30)
            
            //Register form
            Form {
                TextField("Full Name", text: $viewmodel.name)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .autocorrectionDisabled()
                TextField("Email Address", text: $viewmodel.email)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .autocorrectionDisabled()
                    .autocapitalization(.none)
                SecureField("Password", text: $viewmodel.password)
                    .textFieldStyle(DefaultTextFieldStyle())
                    
                TLButton(title: "Register", background: .green) {
                    viewmodel.Register()
                }
                .padding()
            }
            
            Spacer()
        }
    }
}

#Preview {
    RegisterView()
}
