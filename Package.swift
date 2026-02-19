// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MyAPIClient",
    platforms: [.macOS(.v15)],
    products: [
        .library(
            name: "MyAPIClient",
            targets: ["MyAPIClient"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-openapi-generator.git", from: "1.10.4"),
        .package(url: "https://github.com/apple/swift-openapi-runtime.git", from: "1.9.0"),
        .package(url: "https://github.com/swift-server/swift-openapi-async-http-client", from: "1.3.0"),
    ],
    targets: [
        .target(
            name: "MyAPIClient",
            dependencies: [
                .product(name: "OpenAPIRuntime", package: "swift-openapi-runtime"),
                .product(name: "OpenAPIAsyncHTTPClient", package: "swift-openapi-async-http-client"),
            ]
        ),
        .testTarget(
            name: "MyAPIClientTests",
            dependencies: ["MyAPIClient"]
        ),
    ]
)
