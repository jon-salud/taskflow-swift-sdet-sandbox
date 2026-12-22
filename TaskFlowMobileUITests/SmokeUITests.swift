import XCTest

final class SmokeUITests: BaseUITestCase {
    func testLaunchShowsLoginControls() {
        let header = app.staticTexts["session-header"]
        XCTAssertTrue(header.waitForExistence(timeout: 5), "Expected session-header on launch")
        XCTAssertTrue(header.label.contains("TaskFlow"), "Expected header label to mention TaskFlow")
        XCTAssertTrue(app.buttons["login-submit"].waitForExistence(timeout: 5), "Expected login-submit button on launch")
    }
}
