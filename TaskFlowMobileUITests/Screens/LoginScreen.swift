import XCTest

struct LoginScreen {
    let app: XCUIApplication

    private var loginTab: XCUIElement { app.tabBars.buttons["Login"] }
    private var submitButton: XCUIElement { app.buttons["login-submit"] }
    private var authStatus: XCUIElement { app.staticTexts["auth-status"] }

    @discardableResult
    func open() -> Self {
        XCTContext.runActivity(named: "Open Login tab") { _ in
            if loginTab.waitForExistence(timeout: 5) {
                loginTab.tap()
            }
        }
        return self
    }

    @discardableResult
    func signIn(role: String) -> Self {
        XCTContext.runActivity(named: "Sign in as \(role)") { _ in
            let roleButton = app.buttons["role-\(role)"]
            XCTAssertTrue(roleButton.waitForExistence(timeout: 5), "Missing role-\(role) button")
            roleButton.tap()
            XCTAssertTrue(submitButton.waitForExistence(timeout: 5), "Missing login-submit button")
            submitButton.tap()
        }
        return self
    }

    @discardableResult
    func assertAuthStatusContains(
        _ expected: String,
        timeout: TimeInterval = 5,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        let predicate = NSPredicate(format: "label CONTAINS[cd] %@", expected)
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: authStatus)
        let result = XCTWaiter.wait(for: [expectation], timeout: timeout)
        XCTAssertEqual(result, .completed, "Expected auth status containing '\(expected)'", file: file, line: line)
        return self
    }
}
