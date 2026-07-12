import SwiftUI

extension EnvironmentValues {
    @Entry var username: String = "Guest"
}

struct GreetingView: TestableView {
    @Environment(\.username) var username
    var viewInspectorHook: ((GreetingView) -> Void)?

    var body: some View {
        Text("Hello, \(username)!")
            .accessibilityIdentifier("greeting")
            .onAppear { self.viewInspectorHook?(self) }
    }
}

#Preview {
    GreetingView()
        .environment(\.username, "Bob")
}
