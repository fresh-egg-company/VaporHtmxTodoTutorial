# Vapor + Leaf + htmx Todo チュートリアル

このリポジトリは、SwiftのWebフレームワーク **Vapor**、テンプレートエンジン **Leaf**、そしてHTML属性で部分更新を行う **htmx** を組み合わせた小さなTodoアプリのチュートリアルです。

作るものは、Todoの追加、完了/未完了の切り替え、削除をページ全体の再読み込みなしで行うアプリです。データはチュートリアル用にメモリ上へ保存します。

## 完成イメージ

1. ブラウザでトップページを開く
2. フォームにTodoを入力して追加する
3. htmxが `POST /todos` を送り、VaporがTodoを保存する
4. LeafがTodo一覧部分だけのHTML断片を描画する
5. htmxが画面のTodo一覧だけを差し替える
6. 完了切替や削除でも同じようにTodo一覧だけを更新する

## 使っている技術

- Vapor: Swift製のWebフレームワーク
- Leaf: Vapor公式のHTMLテンプレートエンジン
- htmx: `hx-post`、`hx-patch`、`hx-delete`、`hx-target` などのHTML属性で部分更新を実現するライブラリ
- Swift Package Manager: 依存関係管理とビルド

## ディレクトリ構成

```text
.
├── Package.swift
├── Public
│   └── styles
│       └── app.css
├── Resources
│   └── Views
│       ├── index.leaf
│       └── todoList.leaf
├── Sources
│   ├── App
│   │   ├── Models.swift
│   │   ├── TodoStore.swift
│   │   ├── configure.swift
│   │   └── routes.swift
│   └── Run
│       └── main.swift
└── Tests
    └── AppTests
        └── AppTests.swift
```

## セットアップ

Swiftが入っていることを確認します。

```bash
swift --version
```

依存関係を取得してビルドします。

```bash
swift build
```

アプリを起動します。

```bash
swift run
```

起動したら、ブラウザで次のURLを開きます。

```text
http://127.0.0.1:8080
```

終了するときは、ターミナルで `control + c` を押します。

## ルーティング

このアプリの主なルートは次の通りです。

- `GET /`: トップページを表示します。
- `GET /todos`: Todo一覧部分だけを表示します。
- `POST /todos`: Todoを追加し、更新後のTodo一覧部分を返します。
- `PATCH /todos/:id/toggle`: Todoの完了状態を切り替え、更新後のTodo一覧部分を返します。
- `DELETE /todos/:id`: Todoを削除し、更新後のTodo一覧部分を返します。

## htmxのポイント

追加フォームでは、送信先と差し替え先をHTML属性で指定しています。

```html
<form hx-post="/todos"
      hx-target="#todo-list"
      hx-swap="innerHTML">
```

完了切替では `hx-patch`、削除では `hx-delete` を使っています。どの操作でもサーバーは `todoList.leaf` のHTML断片を返し、htmxが `#todo-list` の中身だけを置き換えます。

## テスト

テストは次のコマンドで実行します。

```bash
swift test
```

テストでは、トップページ表示、Todo一覧断片、追加、完了切替、削除を確認しています。

## 改造アイデア

- SQLiteやPostgreSQLへTodoを保存する
- Todoの編集機能を追加する
- 未完了/完了のフィルターを追加する
- 作成日時や期限を表示する
- htmxのローディング表示を追加する

## 参考リンク

- [Vapor Leaf Documentation](https://docs.vapor.codes/leaf/getting-started/)
- [Swift.org: Build a Web Service with Vapor](https://www.swift.org/getting-started/vapor-web-server/)
- [htmx Documentation](https://v1.htmx.org/docs/)
