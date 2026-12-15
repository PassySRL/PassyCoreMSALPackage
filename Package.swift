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
        .package(url: "https://github.com/PassySRL/PassyCorePackage.git", exact: "1.0.56"),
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
                      url: "https://github.com/PassySRL/PassyCoreMSALPackage/releases/download/1.0.113/PassyCoreMSAL-1.0.113.xcframework.zip", checksum: "e7fe6f7ce19af3cb8600be236cbd504027566ad11378ce645fb9855e650b1bda")
    ]
)
