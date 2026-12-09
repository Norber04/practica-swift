// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "PracticaQuiz",
    targets: [
        .target(
            name: "PracticaQuiz",
            path: "PracticaQuiz",
            exclude: [
                "Views",
                "App",
            ]
        )
    ]
)
