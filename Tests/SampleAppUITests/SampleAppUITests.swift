import XCTest

final class SampleAppUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testCompleteStepUpdatesCounter() {
        let app = XCUIApplication()
        app.launch()

        let count = app.staticTexts["completedCount"]
        XCTAssertTrue(count.waitForExistence(timeout: 15))
        XCTAssertEqual(count.label, "0")

        let button = app.buttons["runNextButton"]
        XCTAssertTrue(button.exists)
        button.tap()

        XCTAssertEqual(count.label, "1")
    }
}
