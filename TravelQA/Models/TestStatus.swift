import SwiftUI

enum TestStatus: String, CaseIterable, Identifiable, Codable {
    case notRun = "Not Run"
    case passed = "Passed"
    case failed = "Failed"
    case blocked = "Blocked"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .notRun:
            "circle"
        case .passed:
            "checkmark.circle.fill"
        case .failed:
            "xmark.circle.fill"
        case .blocked:
            "exclamationmark.octagon.fill"
        }
    }

    var color: Color {
        switch self {
        case .notRun:
            .secondary
        case .passed:
            .green
        case .failed:
            .red
        case .blocked:
            .orange
        }
    }
}
