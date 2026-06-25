import SwiftUI

enum BugStatus: String, CaseIterable, Identifiable, Codable {
    case open = "Open"
    case inReview = "In Review"
    case fixed = "Fixed"
    case closed = "Closed"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .open:
            .red
        case .inReview:
            .blue
        case .fixed:
            .green
        case .closed:
            .secondary
        }
    }
}
