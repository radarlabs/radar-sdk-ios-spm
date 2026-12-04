// swift-tools-version:5.6

import PackageDescription

let package = Package(
    name: "RadarSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
          .library(name: "RadarSDK", targets: ["RadarSDK", "_RadarStub"]),
          .library(name: "RadarSDKMotion", targets: ["RadarSDKMotion", "_RadarStub"]),
          .library(name: "RadarSDKIndoors", targets: ["RadarSDKIndoors", "_RadarStub"]),
      ],
      targets: [
        .target(name: "_RadarStub"),
        .binaryTarget(
            name: "RadarSDK",
            url: "https://github.com/radarlabs/radar-sdk-ios/releases/download/4.1.0/RadarSDK.xcframework.zip",
            checksum: "c69d27cebd0cb2c72d3f0bcdd0fb46c26190bf017598806e59d8557c219dcc06" // RadarSDK checksum
        ),
        .binaryTarget(
            name: "RadarSDKMotion",
            url: "https://github.com/radarlabs/radar-sdk-ios/releases/download/4.1.0/RadarSDKMotion.xcframework.zip",
            checksum: "fdee41bf99be5b2015237dcebcd32ec88910fa7f8f84f51f50a9e382618c5536" // RadarSDKMotion checksum
        ),
        .binaryTarget(
            name: "RadarSDKIndoors",
            url: "https://github.com/radarlabs/radar-sdk-ios/releases/download/4.1.0/RadarSDKIndoors.xcframework.zip",
            checksum: "401790f50e206d93dc5aa8b6e0aacbb98007fd91dc7128959ce42c04e17a08ea" // RadarSDKIndoors checksum
        )
    ]
)
