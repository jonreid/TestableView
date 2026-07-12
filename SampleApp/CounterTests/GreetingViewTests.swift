@testable import Counter
import XCTest
import ViewInspector

final class GreetingViewTests: XCTestCase {
    @MainActor
    func test_greets_with_default_username() throws {
        let sut = GreetingView()

        let greeting = try sut.inspect().find(viewWithAccessibilityIdentifier: "greeting").text().string()

        XCTAssertEqual(greeting, "Hello, Guest!")
    }

    // begin-snippet: environment
    @MainActor
    func test_greets_with_injected_username() throws {
        var sut = GreetingView()

        inspectView(&sut, environment: \.username, value: "Alice") { view in
            let greeting = try view.find(viewWithAccessibilityIdentifier: "greeting").text().string()

            XCTAssertEqual(greeting, "Hello, Alice!")
        }
    }
    // end-snippet: environment
}
