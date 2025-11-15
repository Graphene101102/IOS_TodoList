import SwiftUI

struct ProfileView: View {
    @StateObject var viewmodel = ProfileViewViewModel()
    
    var body: some View {
        NavigationView{
            VStack {
                if let user = viewmodel.user {
                    profile(user: user)
    
                    Spacer()
                } else {
                    Text("Loading...")
                }
                
            }
            .navigationTitle("Profile")
        }
        .onAppear{
            viewmodel.fetchUser()
        }
    }
    @ViewBuilder
    func profile(user: User) -> some View {
        Image(systemName: "person.circle")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .foregroundColor(.blue)
            .frame(width: 125, height: 125)
            .padding()
        
        ///info
        VStack(alignment: .leading) {
            HStack {
                Text("Name: ").bold()
                Text(user.name)
            }
            HStack {
                Text("Email: ").bold()
                Text(user.email)
            }
            HStack {
                Text("Member since: ").bold()
                Text("\(Date(timeIntervalSince1970: user.joined).formatted(date: .abbreviated, time: .shortened))")
            }
        }
        .padding()
        ///sign out
        Button("Log out") {
            viewmodel.logout()
        }
        .tint(.red)
        .padding()
    }

}


#Preview {
    ProfileView()
}
