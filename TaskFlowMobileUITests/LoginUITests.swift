import XCTest

final class LoginUITests: BaseUITestCase {
    func testMemberSignInOpensTasks() {
        LoginScreen(app: app)
            .open()
            .signIn(role: "member")

        TasksScreen(app: app)
            .assertLoaded()
    }

    func testCreateTaskShowsToast() {
        LoginScreen(app: app)
            .open()
            .signIn(role: "member")

        TasksScreen(app: app)
            .assertLoaded()
            .createTask(title: "Audit debug hooks")
            .assertToastContains("Created TF-")
    }

    func testNativeConfirmDialogUpdatesResult() {
        let dialogsTab = app.tabBars.buttons["Dialogs"]
        XCTAssertTrue(dialogsTab.waitForExistence(timeout: 5))
        dialogsTab.tap()

        let openDialog = app.buttons["open-confirm-dialog"]
        XCTAssertTrue(openDialog.waitForExistence(timeout: 5))
        openDialog.tap()

        let confirm = app.alerts["Archive Workspace?"].buttons["Confirm"]
        XCTAssertTrue(confirm.waitForExistence(timeout: 5))
        confirm.tap()

        let status = app.staticTexts["confirm-status"]
        let predicate = NSPredicate(format: "label CONTAINS[cd] %@", "Confirmed")
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: status)
        XCTAssertEqual(XCTWaiter.wait(for: [expectation], timeout: 5), .completed)
    }
}

final class BugModeUITests: BaseUITestCase {
    override var extraLaunchEnvironment: [String: String] {
        ["TASKFLOW_BUG_MODES": "api-500"]
    }

    func testApi500BugModeShowsOfflineBanner() {
        TasksScreen(app: app)
            .assertOfflineBannerVisible()
    }
}
