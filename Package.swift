// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VaporHtmxTodoTutorial",
    platforms: [
        .macOS(.v13)
    ],
    dependencies: [
        // Vapor本体です。HTTPサーバー、ルーティング、Request/Responseなどを提供します。
        .package(url: "https://github.com/vapor/vapor.git", from: "4.111.0"),

        // LeafはVapor公式のテンプレートエンジンです。
        // HTMLの中にSwiftから渡した値を埋め込むために使います。
        .package(url: "https://github.com/vapor/leaf.git", from: "4.5.0")
    ],
    targets: [
        .executableTarget(
            name: "Run",
            dependencies: [
                .target(name: "App")
            ],
            path: "Sources/Run"
        ),
        .target(
            name: "App",
            dependencies: [
                .product(name: "Vapor", package: "vapor"),
                .product(name: "Leaf", package: "leaf")
            ],
            path: "Sources/App"
        ),
        .testTarget(
            name: "AppTests",
            dependencies: [
                .target(name: "App"),
                .product(name: "XCTVapor", package: "vapor")
            ],
            path: "Tests/AppTests"
        )
    ]
)
