import Foundation

actor TodoStore {
    private var todos: [TodoItem]

    init(todos: [TodoItem] = TodoItem.samples) {
        self.todos = todos
    }

    func listContext() -> TodoListContext {
        makeListContext()
    }

    func add(title: String) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmedTitle.isEmpty == false else {
            return
        }

        todos.insert(TodoItem(title: trimmedTitle), at: 0)
    }

    func toggle(id: UUID) {
        guard let index = todos.firstIndex(where: { $0.id == id }) else {
            return
        }

        todos[index].isCompleted.toggle()
    }

    func delete(id: UUID) {
        todos.removeAll { $0.id == id }
    }

    private func makeListContext() -> TodoListContext {
        let viewModels = todos.map(TodoViewModel.init(todo:))
        let completedCount = todos.filter(\.isCompleted).count

        return TodoListContext(
            todos: viewModels,
            totalCount: todos.count,
            activeCount: todos.count - completedCount,
            completedCount: completedCount,
            hasTodos: todos.isEmpty == false
        )
    }
}

struct TodoItem: Sendable {
    let id: UUID
    var title: String
    var isCompleted: Bool

    init(id: UUID = UUID(), title: String, isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }

    static let samples = [
        TodoItem(title: "Vaporのルートを読む"),
        TodoItem(title: "Leafテンプレートを編集する"),
        TodoItem(title: "htmxで部分更新を試す", isCompleted: true)
    ]
}

private extension TodoViewModel {
    init(todo: TodoItem) {
        self.id = todo.id
        self.title = todo.title
        self.isCompleted = todo.isCompleted
        self.completedClass = todo.isCompleted ? "is-completed" : ""
        self.completedLabel = todo.isCompleted ? "未完了に戻す" : "完了にする"
    }
}
