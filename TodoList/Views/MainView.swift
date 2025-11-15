//
//  ContentView.swift
//  TodoList
//
//  Created by Hoàng Nguyễn Quag Việt on 13/11/25.
//

import SwiftUI

struct MainView: View {
    @StateObject var viewmodel = MainViewViewModel()
    
    var body: some View {
        if !viewmodel.currentUserId.isEmpty, viewmodel.IsSignedIn {
                accountView
        } else {
            LoginView()
        }
    }
    
    @ViewBuilder
    var accountView: some View{
        TabView{
            ToDoListView(userId:  viewmodel.currentUserId)
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                }
            
        }
    }
}

#Preview {
    MainView()
}
