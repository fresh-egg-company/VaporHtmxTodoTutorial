import Leaf
import Vapor

/// Vaporアプリ全体の設定を行います。
///
/// - Leafをビューエンジンとして登録します。
/// - Publicディレクトリ配下のCSSなどを配信できるようにします。
/// - routes.swiftで定義したルーティングを読み込みます。
public func configure(_ app: Application) throws {
    app.todoStore = TodoStore()

    // Leafテンプレートを `req.view.render(...)` で描画できるようにします。
    app.views.use(.leaf)

    // 開発中はLeafテンプレートのキャッシュを無効にしておくと、
    // `.leaf`ファイルを保存してブラウザを更新するだけで変更を確認できます。
    app.leaf.cache.isEnabled = app.environment != .development

    // `/styles/app.css` のようなPublic配下の静的ファイルを配信します。
    // FileMiddlewareを入れないと、CSSや画像にブラウザからアクセスできません。
    app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

    try routes(app)
}

private struct TodoStoreKey: StorageKey {
    typealias Value = TodoStore
}

extension Application {
    var todoStore: TodoStore {
        get {
            storage[TodoStoreKey.self]!
        }
        set {
            storage[TodoStoreKey.self] = newValue
        }
    }
}
