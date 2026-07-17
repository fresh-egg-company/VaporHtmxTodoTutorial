import XCTVapor
@testable import App

final class AppTests: XCTestCase {
    func testHomePageRendersTodoApp() async throws {
        let app = try await Application.make(.testing)
        try configure(app)
        addTeardownBlock {
            try await app.asyncShutdown()
        }

        try await app.test(.GET, "/") { response async in
            XCTAssertEqual(response.status, .ok)
            XCTAssertContains(response.body.string, "新しいTodo")
            XCTAssertContains(response.body.string, "hx-post=\"/todos\"")
            XCTAssertContains(response.body.string, "Vaporのルートを読む")
        }
    }

    func testTodoListEndpointRendersListFragment() async throws {
        let app = try await Application.make(.testing)
        try configure(app)
        addTeardownBlock {
            try await app.asyncShutdown()
        }

        try await app.test(.GET, "/todos") { response async in
            XCTAssertEqual(response.status, .ok)
            XCTAssertContains(response.body.string, "合計 3")
            XCTAssertContains(response.body.string, "未完了 2")
            XCTAssertContains(response.body.string, "完了 1")
        }
    }

    func testCanCreateTodo() async throws {
        let app = try await Application.make(.testing)
        try configure(app)
        addTeardownBlock {
            try await app.asyncShutdown()
        }

        try await app.test(
            .POST,
            "/todos",
            beforeRequest: { request in
                request.headers.contentType = .urlEncodedForm
                request.body = ByteBuffer(string: "title=テストを書く")
            },
            afterResponse: { response async in
                XCTAssertEqual(response.status, .ok)
                XCTAssertContains(response.body.string, "テストを書く")
                XCTAssertContains(response.body.string, "合計 4")
                XCTAssertContains(response.body.string, "未完了 3")
            }
        )
    }

    func testCanToggleTodo() async throws {
        let app = try await Application.make(.testing)
        try configure(app)
        addTeardownBlock {
            try await app.asyncShutdown()
        }

        let firstTodoID = await app.todoStore.listContext().todos[0].id

        try await app.test(.PATCH, "/todos/\(firstTodoID)/toggle") { response async in
            XCTAssertEqual(response.status, .ok)
            XCTAssertContains(response.body.string, "未完了 1")
            XCTAssertContains(response.body.string, "完了 2")
        }
    }

    func testCanDeleteTodo() async throws {
        let app = try await Application.make(.testing)
        try configure(app)
        addTeardownBlock {
            try await app.asyncShutdown()
        }

        let firstTodoID = await app.todoStore.listContext().todos[0].id

        try await app.test(.DELETE, "/todos/\(firstTodoID)") { response async in
            XCTAssertEqual(response.status, .ok)
            XCTAssertContains(response.body.string, "合計 2")
            XCTAssertFalse(response.body.string.contains("Vaporのルートを読む"))
        }
    }
}
