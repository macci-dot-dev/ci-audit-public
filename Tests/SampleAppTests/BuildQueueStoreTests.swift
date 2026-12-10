import XCTest
@testable import SampleApp

final class BuildQueueStoreTests: XCTestCase {
    func testEnqueueDeduplicatesWhilePreservingOrder() {
        var store = BuildQueueStore(items: ["Build"])
        XCTAssertTrue(store.enqueue("Test"))
        XCTAssertFalse(store.enqueue("Build"))
        XCTAssertFalse(store.enqueue("   "))
        XCTAssertEqual(Array(store.items), ["Build", "Test"])
    }

    func testCompleteNextAdvancesQueueAndCounter() {
        var store = BuildQueueStore(items: ["Step 1", "Step 2"])
        XCTAssertEqual(store.completeNext(), "Step 1")
        XCTAssertEqual(store.completedCount, 1)
        XCTAssertEqual(store.completeNext(), "Step 2")
        XCTAssertEqual(store.completedCount, 2)
        XCTAssertNil(store.completeNext())
    }
}
