import Foundation
import Vapor

/// アプリで使うルートをまとめて登録します。
public func routes(_ app: Application) throws {
    // トップページです。Todoフォームと一覧をLeafで描画します。
    app.get { req async throws -> View in
        let list = await req.application.todoStore.listContext()
        return try await req.view.render("index", PageContext(title: "Vapor + Leaf + htmx Todo", list: list))
    }

    app.get("todos") { req async throws -> View in
        try await renderTodoList(for: req)
    }

    app.post("todos") { req async throws -> View in
        let input = try req.content.decode(CreateTodoRequest.self)
        await req.application.todoStore.add(title: input.title)
        return try await renderTodoList(for: req)
    }

    app.patch("todos", ":id", "toggle") { req async throws -> View in
        if let id = req.parameters.get("id", as: UUID.self) {
            await req.application.todoStore.toggle(id: id)
        }

        return try await renderTodoList(for: req)
    }

    app.delete("todos", ":id") { req async throws -> View in
        if let id = req.parameters.get("id", as: UUID.self) {
            await req.application.todoStore.delete(id: id)
        }

        return try await renderTodoList(for: req)
    }
}

private func renderTodoList(for req: Request) async throws -> View {
    let list = await req.application.todoStore.listContext()
    return try await req.view.render("todoList", list)
}
