import Foundation

struct ToDoListItem: Codable, Identifiable {
    let id: String
    let tittle: String
    let dueDate: TimeInterval
    let createDate: TimeInterval
    var isDone: Bool
    
    mutating func setDone(_ state: Bool) {
        isDone = state
    }
}
