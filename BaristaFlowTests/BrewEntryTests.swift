import Testing
@testable import BaristaFlow

struct BaristaFlowTests {

    // MARK: - BrewEntry Model Tests

    @Test func testBrewEntryDefaultValues() {
        let entry = BrewEntry()
        #expect(entry.method == .espresso)
        #expect(entry.doseWeight == 18)
        #expect(entry.yieldWeight == 36)
        #expect(entry.brewTime == 25)
        #expect(entry.waterTemp == 93)
        #expect(entry.rating == 0)
        #expect(entry.grindSize == "")
    }

    @Test func testBrewEntryExtractionRatio() {
        let entry = BrewEntry(doseWeight: 18, yieldWeight: 36)
        #expect(entry.extractionRatio == 2.0)

        let entry2 = BrewEntry(doseWeight: 15, yieldWeight: 250)
        #expect(abs(entry2.extractionRatio - 16.67) < 0.01)
    }

    @Test func testBrewEntryExtractionRatioZeroDose() {
        let entry = BrewEntry(doseWeight: 0, yieldWeight: 36)
        #expect(entry.extractionRatio == 0)
    }

    @Test func testBrewEntryRatingClamped() {
        let entry = BrewEntry(rating: 10)
        #expect(entry.rating == 5)

        let entry2 = BrewEntry(rating: -3)
        #expect(entry2.rating == 0)
    }

    // MARK: - BrewMethod Tests

    @Test func testBrewMethodAllCases() {
        #expect(BrewMethod.allCases.count == 8)
    }

    @Test func testBrewMethodDefaults() {
        let espresso = BrewMethod.espresso
        #expect(espresso.defaultDose == 18)
        #expect(espresso.defaultYield == 36)
        #expect(espresso.defaultTime == 25)

        let v60 = BrewMethod.v60
        #expect(v60.defaultDose == 15)
        #expect(v60.defaultYield == 250)
        #expect(v60.defaultTime == 180)
    }

    // MARK: - CoffeeBean Model Tests

    @Test func testCoffeeBeanDefaultValues() {
        let bean = CoffeeBean()
        #expect(bean.name == "")
        #expect(bean.origin == "")
        #expect(bean.roastLevel == .medium)
        #expect(bean.isFinished == false)
    }

    @Test func testCoffeeBeanCreation() {
        let bean = CoffeeBean(
            name: "Ethiopian Yirgacheffe",
            origin: "Ethiopia",
            roaster: "Blue Bottle",
            roastLevel: .light
        )
        #expect(bean.name == "Ethiopian Yirgacheffe")
        #expect(bean.origin == "Ethiopia")
        #expect(bean.roaster == "Blue Bottle")
        #expect(bean.roastLevel == .light)
    }

    // MARK: - RoastLevel Tests

    @Test func testRoastLevelAllCases() {
        #expect(RoastLevel.allCases.count == 5)
    }

    @Test func testRoastLevelColors() {
        #expect(RoastLevel.light.color == "C8A96E")
        #expect(RoastLevel.dark.color == "3E2716")
    }
}
