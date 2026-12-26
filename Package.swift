// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "VidogridStudio",
    products: [
        .library(name: "VidogridStudio", targets: ["VidogridStudio"]),
    ],
    targets: [
        .target(name: "VidogridStudio"),
    ]
)
