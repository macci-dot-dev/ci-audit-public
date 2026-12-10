# macCI iOS Integration Test App (`SampleApp`)

Continuous integration test repository for verifying macCI runners end-to-end with a real SwiftUI iOS application.

## What is inside
- **`SampleApp`** (`Sources/SampleApp/`): SwiftUI iOS app using `apple/swift-collections` (`OrderedCollections`) via SwiftPM to exercise real dependency resolution and incremental `DerivedData` + SwiftPM caching.
- **`SampleAppTests`** (`Tests/SampleAppTests/`): XCTest unit tests on iOS Simulator.
- **`SampleAppUITests`** (`Tests/SampleAppUITests/`): XCUITest launching the app and verifying UI state on iOS Simulator.
- **`project.yml`**: XcodeGen project spec (`xcodegen generate`).
- **`.github/workflows/ios-ci.yml`**: Runs on `main` pushes, pull requests, and manual `workflow_dispatch` (supports choosing `macci-cache` vs `macci` and toggling UI tests).
