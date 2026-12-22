import XCTest

class BaseUITestCase: XCTestCase {
    var app: XCUIApplication!
    var extraLaunchEnvironment: [String: String] { [:] }

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["-ui-testing", "-reset-state"]
        app.launchEnvironment = ["TASKFLOW_BUG_MODES": ""].merging(extraLaunchEnvironment) { _, new in new }
        app.launch()
    }

    override func tearDownWithError() throws {
        if let testRun, testRun.failureCount > 0 {
            let screenshot = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
            screenshot.name = "failure-screenshot"
            screenshot.lifetime = .keepAlways
            add(screenshot)

            let tree = XCTAttachment(string: app.debugDescription)
            tree.name = "ui-hierarchy"
            tree.lifetime = .keepAlways
            add(tree)
        }
        app.terminate()
    }
}
