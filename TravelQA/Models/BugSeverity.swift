import SwiftUI

enum BugSeverity: String, CaseIterable, Identifiable, Codable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"
    case critical = "Critical"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .low:
            .green
        case .medium:
            .yellow
        case .high:
            .orange
        case .critical:
            .red
        }
    }
}
