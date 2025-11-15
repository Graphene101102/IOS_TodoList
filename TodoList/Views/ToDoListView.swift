//
//  ToDoListView.swift
//  TodoList
//
//  Created by Hoàng Nguyễn Quag Việt on 13/11/25.
//

import SwiftUI
import FirebaseFirestore

struct ToDoListView: View {
    @StateObject var viewmodel : ToDoListViewViewModel
    @FirestoreQuery var items: [ToDoListItem]
    
    init(userId: String) {
        self._viewmodel = StateObject(wrappedValue: ToDoListViewViewModel(userId: userId))

        self._items = FirestoreQuery(
            collectionPath: "users/\(userId)/todos"
        )
    }
    
    var body: some View {
        NavigationView{
            VStack {
                List(items) {items in
                    ToDoListItemView(item: items)
                        .swipeActions{
                            Button("Delete") {
                                //Delete
                                viewmodel.delete(id: items.id)
                            }
                            .tint(.red)
                        }
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("To Do List")
            .toolbar{
                Button {
                    viewmodel.showingNewItemView = true
                } label: {
                    Image(systemName: "plus")
                }

            }
            .sheet(isPresented: $viewmodel.showingNewItemView){
                NewItemView(newItemPresented: $viewmodel.showingNewItemView)
            }
        }
    }
}

#Preview {
    ToDoListView(userId: "uuK1swImFpa6FyzYcj9E7d8aKti2")
}
