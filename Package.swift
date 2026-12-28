// swift-tools-version:5.9
import PackageDescription

let versionInfo = "1.3.1"

let package = Package(
    name: "CubeXKit",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "CubeXKit",
            targets: ["CubeXKit", "CubeXKitResources"]
        ),
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "CubeXKit",
            url: "https://nexus.adforus.com/repository/cubid_iOS/CubeX/\(versionInfo)/CubeXKit-SPM.zip",
            checksum: "49e552ab3cf7614cc08122f53a6e0ad28c4168f0d10eac031a935fdbc3a6870a"
        ),
        .target(
            name: "CubeXKitResources",
            path: "Sources/CubeXKitResources",
            resources: [
                .copy("CubeXResources.bundle")
            ]
        )
    ]
)
