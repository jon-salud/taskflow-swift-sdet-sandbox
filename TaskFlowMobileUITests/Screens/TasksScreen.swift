import XCTest

struct TasksScreen {
    let app: XCUIApplication

    private var tasksTab: XCUIElement { app.tabBars.buttons["Tasks"] }
    private var createButton: XCUIElement { app.buttons["open-create-task"] }
    private var titleInput: XCUIElement { app.textFields["task-title-input"] }
    private var saveButton: XCUIElement { app.buttons["save-task-btn"] }
    private var toast: XCUIElement { app.staticTexts["status-toast"] }
    private var offlineBanner: XCUIElement { app.staticTexts["offline-retry-banner"] }

    @discardableResult
    func assertLoaded(
        timeout: TimeInterval = 5,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        XCTAssertTrue(createButton.waitForExistence(timeout: timeout), "Tasks screen did not load", file: file, line: line)
        return self
    }

    @discardableResult
    func open() -> Self {
        XCTContext.runActivity(named: "Open Tasks tab") { _ in
            XCTAssertTrue(tasksTab.waitForExistence(timeout: 5), "Missing Tasks tab")
            tasksTab.tap()
        }
        return self
    }

    @discardableResult
    func createTask(title: String) -> Self {
        XCTContext.runActivity(named: "Create task '\(title)'") { _ in
            XCTAssertTrue(createButton.waitForExistence(timeout: 5), "Missing open-create-task button")
            createButton.tap()
            XCTAssertTrue(titleInput.waitForExistence(timeout: 5), "Missing task-title-input field")
            titleInput.tap()
            titleInput.typeText(title)
            XCTAssertTrue(saveButton.waitForExistence(timeout: 5), "Missing save-task-btn button")
            saveButton.tap()
        }
        return self
    }

    @discardableResult
    func assertToastContains(
        _ expected: String,
        timeout: TimeInterval = 5,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        let predicate = NSPredicate(format: "label CONTAINS[cd] %@", expected)
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: toast)
        let result = XCTWaiter.wait(for: [expectation], timeout: timeout)
        XCTAssertEqual(result, .completed, "Expected toast containing '\(expected)'", file: file, line: line)
        return self
    }

    @discardableResult
    func assertOfflineBannerVisible(
        timeout: TimeInterval = 5,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        XCTAssertTrue(offlineBanner.waitForExistence(timeout: timeout), "Expected offline-retry-banner", file: file, line: line)
        return self
    }
}
