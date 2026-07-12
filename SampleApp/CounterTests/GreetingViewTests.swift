@testable import Counter
import XCTest
import ViewInspector

final class GreetingViewTests: XCTestCase {
    @MainActor
    func test_greets_with_injected_username() throws {
        var sut = GreetingView()

        inspectView(&sut, environment: \.username, value: "Alice") { view in
            let greeting = try view.find(viewWithAccessibilityIdentifier: "greeting").text().string()

            XCTAssertEqual(greeting, "Hello, Alice!")
        }
    }
}
