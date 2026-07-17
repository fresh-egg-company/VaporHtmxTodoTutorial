import Foundation
import Vapor

/// トップページのLeafテンプレートへ渡すデータです。
struct PageContext: Encodable {
    let title: String
    let list: TodoListContext
}

struct TodoListContext: Encodable {
    let todos: [TodoViewModel]
    let totalCount: Int
    let activeCount: Int
    let completedCount: Int
    let hasTodos: Bool
}

struct TodoViewModel: Encodable {
    let id: UUID
    let title: String
    let isCompleted: Bool
    let completedClass: String
    let completedLabel: String
}

struct CreateTodoRequest: Content {
    let title: String
}
