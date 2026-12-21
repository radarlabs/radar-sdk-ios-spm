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
            url: "https://github.com/radarlabs/radar-sdk-ios/releases/download/4.2.0/RadarSDK.xcframework.zip",
            checksum: "cd056b6bd419408ad850fe995843c480e5185ddaccb67eed6694ee3bc0d91c5f" // RadarSDK checksum
        ),
        .binaryTarget(
            name: "RadarSDKMotion",
            url: "https://github.com/radarlabs/radar-sdk-ios/releases/download/4.2.0/RadarSDKMotion.xcframework.zip",
            checksum: "d119ac727ba4158870eb731eaeed9bb78d06b2947a5d935b09a9430e7ba136ad" // RadarSDKMotion checksum
        ),
        .binaryTarget(
            name: "RadarSDKIndoors",
            url: "https://github.com/radarlabs/radar-sdk-ios/releases/download/4.2.0/RadarSDKIndoors.xcframework.zip",
            checksum: "297b54b86acc15cd7c156e3855a9af5a5f16361c10f90bb2f660fdd507a8bb87" // RadarSDKIndoors checksum
        )
    ]
)
