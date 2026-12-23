// swift-tools-version: 5.9
//
// Dev Scenario in-app instrumentation SDK for iOS, distributed as a prebuilt binary.
// Generated at release time; do not edit by hand.
//
// The product links two frameworks: the SDK, and a tiny Obj-C one whose `+load` registers for the app's
// did-finish-launching notification, so linking the product is enough for the SDK to start at launch.
import PackageDescription

let package = Package(
    name: "DevScenarioAppInstrumentation",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "DevScenarioAppInstrumentation",
            targets: ["DevScenarioAppInstrumentation", "DevScenarioAppInstrumentationAutoStart"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "DevScenarioAppInstrumentation",
            url: "https://github.com/devscenario/app-instrumentation-ios/releases/download/1.2.6/DevScenarioAppInstrumentation.xcframework.zip",
            checksum: "795dd3c5b09bd83a9c54c05d2dfd307c442e1f8468fcc8903c629d44fac1922c"
        ),
        .binaryTarget(
            name: "DevScenarioAppInstrumentationAutoStart",
            url: "https://github.com/devscenario/app-instrumentation-ios/releases/download/1.2.6/DevScenarioAppInstrumentationAutoStart.xcframework.zip",
            checksum: "c12047765ec56b0f224ff7223c1693fe02c7baed1766ffb4b66cbf6cf874c3df"
        )
    ]
)
