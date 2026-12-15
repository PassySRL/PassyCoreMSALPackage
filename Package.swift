// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "PassyCoreMSALPackage",
    platforms: [.iOS("15.6")],
    products: [
        .library(name: "PassyCoreMSAL",
                 targets: ["PassyCoreMSALDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/PassySRL/PassyCorePackage.git", exact: "1.0.57"),
        .package(url: "https://github.com/AzureAD/microsoft-authentication-library-for-objc.git",
                 from: "1.0.0")
    ],
    targets: [
        .target(name: "PassyCoreMSALDependencies",
                dependencies: ["PassyCoreMSAL",
                               .product(name: "PassyCore",
                                        package: "PassyCorePackage"),
                               .product(name: "MSAL",
                                        package: "microsoft-authentication-library-for-objc")]),
        .binaryTarget(name: "PassyCoreMSAL",
                      url: "https://github.com/PassySRL/PassyCoreMSALPackage/releases/download/1.0.114/PassyCoreMSAL-1.0.114.xcframework.zip", checksum: "1b44482ad8ce0a34129d03979408af50792ae4fc9fc208ac6a9e834e1e7ebdb5")
    ]
)
