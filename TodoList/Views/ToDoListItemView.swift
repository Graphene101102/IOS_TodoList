//
//  ToDoListItemView.swift
//  TodoList
//
//  Created by Hoàng Nguyễn Quag Việt on 13/11/25.
//

import SwiftUI

struct ToDoListItemView: View {
    @StateObject var viewmodel = ToDoListItemViewViewModel()
    let item: ToDoListItem
    
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Text(item.tittle)
                    .font(.body)
                
                Text("\(Date(timeIntervalSince1970: item.dueDate).formatted(date: .abbreviated, time: .shortened))")
                    .font(.footnote)
                    .foregroundColor(Color(.secondaryLabel))
            }
            Spacer()
            
            Button {
                //check
                viewmodel.toggleIsDone(item: item)
            } label: {
                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
            }

            
        }
    }
}

#Preview {
    ToDoListItemView(item: .init(
        id: "123",
        tittle: "abc",
        dueDate: Date().timeIntervalSince1970,
        createDate: Date().timeIntervalSince1970,
        isDone: true))
}
