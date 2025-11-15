import Foundation
import Combine
import FirebaseAuth
import FirebaseFirestore

class NewItemViewViewModel: ObservableObject {
    @Published var tittle = ""
    @Published var showAlert = false
    @Published var dueDate = Date()
    
    func save() {
        guard canSave else {
            return
        }
        //Get current UserId
        guard let uId = Auth.auth().currentUser?.uid else {
            return
        }
        
        //Create item
        let newId = UUID().uuidString
        let newItem = ToDoListItem(
            id: newId,
            tittle: tittle,
            dueDate: dueDate.timeIntervalSince1970,
            createDate: Date().timeIntervalSince1970,
            isDone: false)
         
        //Save item
        let db = Firestore.firestore()
        db.collection("users")
            .document(uId)
            .collection("todos")
            .document(newId)
            .setData(newItem.asDictionary())
        
    }
    
    var canSave: Bool {
        guard !tittle.trimmingCharacters(in: .whitespaces).isEmpty else {
            return false
        }
        guard dueDate > Date().addingTimeInterval(-86400) else {
            return false
        }
        return true
    }
    
    init() {}
}
