//
//  NewItemView.swift
//  TodoList
//
//  Created by Hoàng Nguyễn Quag Việt on 13/11/25.
//

import SwiftUI

struct NewItemView: View {
    @StateObject var viewmodel = NewItemViewViewModel()
    @Binding var newItemPresented: Bool
    
    var body: some View {
        VStack {
            Text("New Item")
                .font(.system(size: 32))
                .bold()
                .padding(.top, 100)
            
            Form {
                TextField("Tittle", text: $viewmodel.tittle)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .font(.system(size: 20))
                
                DatePicker("Due Date", selection: $viewmodel.dueDate)
                    .datePickerStyle(GraphicalDatePickerStyle())
                
                TLButton(title: "Save", background: .pink){
                    if viewmodel.canSave {
                        viewmodel.save()
                        newItemPresented = false
                    } else {
                        viewmodel.showAlert = true
                    }
                }
            }
            .alert(isPresented: $viewmodel.showAlert){
                Alert(title: Text("Error"), message: Text("Please fill in all fields and select due date newer than today"))
            }
        }
    }
}

#Preview {
    NewItemView(newItemPresented: Binding(get: {
        return true
    }, set: { _ in
        
    }))
}
