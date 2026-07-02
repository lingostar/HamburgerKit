// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "HamburgerKit",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        // 순수 도메인 로직 (Foundation만 사용)
        .library(name: "HamburgerKit", targets: ["HamburgerKit"]),
        // 재사용 SwiftUI 컴포넌트 (HamburgerKit에 의존)
        .library(name: "BurgerUI", targets: ["BurgerUI"]),
    ],
    targets: [
        .target(
            name: "HamburgerKit",
            resources: [
                // 번들에 포함될 기본 재료 카탈로그 → Bundle.module 로 로드
                .process("Resources"),
            ]
        ),
        .target(
            name: "BurgerUI",
            dependencies: ["HamburgerKit"]
        ),
        .testTarget(
            name: "HamburgerKitTests",
            dependencies: ["HamburgerKit"]
        ),
    ]
)
