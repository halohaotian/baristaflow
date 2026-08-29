import XCTest

final class BaristaFlowDeepLinkUITests: XCTestCase {

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
    }

    // MARK: - Cold Launch

    func testColdLaunchShowsFirstTab() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.tabBars.buttons["Brew"].waitForExistence(timeout: 20))
    }

    func testTabBarButtonsExist() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.tabBars.firstMatch.waitForExistence(timeout: 20))
        XCTAssertTrue(app.tabBars.buttons["Brew"].exists)
        XCTAssertTrue(app.tabBars.buttons["Journal"].exists)
        XCTAssertTrue(app.tabBars.buttons["Beans"].exists)
        XCTAssertTrue(app.tabBars.buttons["Insights"].exists)
        XCTAssertTrue(app.tabBars.buttons["Settings"].exists)
    }

    func testAppStaysRunning() {
        let app = XCUIApplication()
        app.launch()
        _ = app.wait(for: .runningForeground, timeout: 15)
        sleep(3)
        XCTAssertEqual(app.state, .runningForeground)
    }

    // MARK: - Deep Link Navigation

    func testDeepLinkToJournal() {
        let app = XCUIApplication()
        app.launchArguments = ["-baristaflow-route", "journal"]
        app.launch()
        let tab = app.tabBars.buttons["Journal"]
        XCTAssertTrue(tab.waitForExistence(timeout: 20))
        XCTAssertTrue(tab.isSelected)
    }

    func testDeepLinkToBeans() {
        let app = XCUIApplication()
        app.launchArguments = ["-baristaflow-route", "beans"]
        app.launch()
        let tab = app.tabBars.buttons["Beans"]
        XCTAssertTrue(tab.waitForExistence(timeout: 20))
        XCTAssertTrue(tab.isSelected)
    }

    func testDeepLinkToInsights() {
        let app = XCUIApplication()
        app.launchArguments = ["-baristaflow-route", "insights"]
        app.launch()
        let tab = app.tabBars.buttons["Insights"]
        XCTAssertTrue(tab.waitForExistence(timeout: 20))
        XCTAssertTrue(tab.isSelected)
    }

    func testDeepLinkToSettings() {
        let app = XCUIApplication()
        app.launchArguments = ["-baristaflow-route", "settings"]
        app.launch()
        let tab = app.tabBars.buttons["Settings"]
        XCTAssertTrue(tab.waitForExistence(timeout: 20))
        XCTAssertTrue(tab.isSelected)
    }
}
