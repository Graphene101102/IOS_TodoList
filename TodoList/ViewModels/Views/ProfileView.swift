//
//  ProfileView.swift
//  TodoList
//
//  Created by Hoàng Nguyễn Quag Việt on 13/11/25.
//

import SwiftUI

struct ProfileView: View {
    @StateObject var viewmodel = ProfileViewViewModel()
    
    var body: some View {
        NavigationView{
            VStack {
                
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}
