import XCTest
@testable import HamburgerKit

final class HamburgerKitTests: XCTestCase {
    private func bottomBun() -> Ingredient {
        .init(name: "🍞 아랫빵", supplier: "베를린 바게트", price: 500, kcal: 120, role: .bottomBun)
    }
    private func topBun() -> Ingredient {
        .init(name: "🍞 윗빵", supplier: "베를린 바게트", price: 500, kcal: 120, role: .topBun)
    }
    private func patty() -> Ingredient {
        .init(name: "🥩 패티", supplier: "밥스 버거스", price: 3000, kcal: 250, role: .patty)
    }

    func testBuildsValidHamburger() throws {
        var builder = HamburgerBuilder()
        builder.add(bottomBun())
        builder.add(patty())
        builder.add(topBun())

        let burger = try builder.build()

        XCTAssertEqual(burger.ingredients.count, 3)
        XCTAssertEqual(burger.totalPrice, 4000)
        XCTAssertEqual(burger.totalCalories, 490)
    }

    func testEmptyThrows() {
        let builder = HamburgerBuilder()
        XCTAssertThrowsError(try builder.build()) {
            XCTAssertEqual($0 as? HamburgerError, .empty)
        }
    }

    func testMissingBottomBunThrows() {
        var builder = HamburgerBuilder()
        builder.add(patty())
        builder.add(topBun())
        XCTAssertThrowsError(try builder.build()) {
            XCTAssertEqual($0 as? HamburgerError, .missingBottomBun)
        }
    }

    func testMissingTopBunThrows() {
        var builder = HamburgerBuilder()
        builder.add(bottomBun())
        builder.add(patty())
        XCTAssertThrowsError(try builder.build()) {
            XCTAssertEqual($0 as? HamburgerError, .missingTopBun)
        }
    }

    func testNoPattyThrows() {
        var builder = HamburgerBuilder()
        builder.add(bottomBun())
        builder.add(topBun())
        XCTAssertThrowsError(try builder.build()) {
            XCTAssertEqual($0 as? HamburgerError, .noPatty)
        }
    }

    func testStandardMenuLoadsFromResource() {
        let menu = Menu.standard()
        XCTAssertFalse(menu.isEmpty, "번들 리소스에서 재료를 읽어와야 한다")
        XCTAssertEqual(menu.first?.role, .bottomBun)
        XCTAssertEqual(menu.last?.role, .topBun)
    }

    func testClassicCheeseburgerBuilds() throws {
        let burger = try Menu.classicCheeseburger()
        XCTAssertEqual(burger.ingredients.first?.role, .bottomBun)
        XCTAssertEqual(burger.ingredients.last?.role, .topBun)
        XCTAssertTrue(burger.ingredients.contains { $0.role == .patty })
    }
}
