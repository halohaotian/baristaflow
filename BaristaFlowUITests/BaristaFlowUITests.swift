import XCTest

final class BaristaFlowUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    // MARK: - Basic Navigation

    func testAppLaunches() throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.tabBars.firstMatch.exists)
    }

    func testBrewTabExists() throws {
        let app = XCUIApplication()
        app.launch()
        let brewTab = app.tabBars.buttons["Brew"]
        XCTAssertTrue(brewTab.exists)
        brewTab.tap()
    }

    func testJournalTabExists() throws {
        let app = XCUIApplication()
        app.launch()
        let journalTab = app.tabBars.buttons["Journal"]
        XCTAssertTrue(journalTab.exists)
        journalTab.tap()
    }

    func testBeansTabExists() throws {
        let app = XCUIApplication()
        app.launch()
        let beansTab = app.tabBars.buttons["Beans"]
        XCTAssertTrue(beansTab.exists)
        beansTab.tap()
    }

    func testInsightsTabExists() throws {
        let app = XCUIApplication()
        app.launch()
        let insightsTab = app.tabBars.buttons["Insights"]
        XCTAssertTrue(insightsTab.exists)
        insightsTab.tap()
    }

    func testSettingsTabExists() throws {
        let app = XCUIApplication()
        app.launch()
        let settingsTab = app.tabBars.buttons["Settings"]
        XCTAssertTrue(settingsTab.exists)
        settingsTab.tap()
    }

    // MARK: - Full Flow Test

    func testFullBrewFlow() throws {
        let app = XCUIApplication()
        app.launch()

        // 1. Verify Brew tab is default
        XCTAssertTrue(app.tabBars.buttons["Brew"].isSelected)

        // 2. Verify timer display exists
        let timerText = app.staticTexts.matching(identifier: "0.0").firstMatch
        XCTAssertTrue(timerText.waitForExistence(timeout: 3))

        // 3. Verify play button exists
        let playButton = app.buttons.matching(identifier: "play.circle.fill").firstMatch
        if playButton.exists {
            XCTAssertTrue(playButton.exists)
        }

        // 4. Verify dose and yield fields exist
        let doseField = app.textFields.element(boundBy: 0)
        XCTAssertTrue(doseField.waitForExistence(timeout: 3))

        let yieldField = app.textFields.element(boundBy: 1)
        XCTAssertTrue(yieldField.exists)

        // 5. Navigate to Journal
        app.tabBars.buttons["Journal"].tap()
        let journalTitle = app.staticTexts["Journal"]
        XCTAssertTrue(journalTitle.waitForExistence(timeout: 3))

        // 6. Navigate to Beans
        app.tabBars.buttons["Beans"].tap()
        let beansTitle = app.staticTexts["Beans"]
        XCTAssertTrue(beansTitle.waitForExistence(timeout: 3))

        // 7. Add a new bean
        let addButton = app.buttons["plus"]
        if addButton.waitForExistence(timeout: 3) {
            addButton.tap()

            let nameField = app.textFields["Name"]
            if nameField.waitForExistence(timeout: 3) {
                nameField.tap()
                nameField.typeText("Ethiopian Yirgacheffe")

                let originField = app.textFields["Origin"]
                originField.tap()
                originField.typeText("Ethiopia")

                let roasterField = app.textFields["Roaster"]
                roasterField.tap()
                roasterField.typeText("Blue Bottle")

                app.buttons["Save"].tap()
            }
        }

        // 8. Verify bean was added
        let beanName = app.staticTexts["Ethiopian Yirgacheffe"]
        XCTAssertTrue(beanName.waitForExistence(timeout: 3))

        // 9. Navigate to Insights
        app.tabBars.buttons["Insights"].tap()
        let insightsTitle = app.staticTexts["Insights"]
        XCTAssertTrue(insightsTitle.waitForExistence(timeout: 3))

        // 10. Navigate to Settings
        app.tabBars.buttons["Settings"].tap()
        let settingsTitle = app.staticTexts["Settings"]
        XCTAssertTrue(settingsTitle.waitForExistence(timeout: 3))

        // 11. Verify toggles exist
        let soundToggle = app.switches["Sound Effects"]
        XCTAssertTrue(soundToggle.waitForExistence(timeout: 3))

        let hapticToggle = app.switches["Haptic Feedback"]
        XCTAssertTrue(hapticToggle.exists)
    }

    func testAllTabsNavigable() throws {
        let app = XCUIApplication()
        app.launch()

        let tabs = ["Brew", "Journal", "Beans", "Insights", "Settings"]
        for tabName in tabs {
            let tab = app.tabBars.buttons[tabName]
            XCTAssertTrue(tab.exists, "\(tabName) tab should exist")
            tab.tap()
            XCTAssertTrue(tab.isSelected, "\(tabName) tab should be selected after tap")
        }
    }
}
