import SwiftUI

struct SeverityBadge: View {
    let severity: BugSeverity

    var body: some View {
        Text(severity.rawValue)
            .font(.caption.weight(.semibold))
            .foregroundStyle(severity.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(severity.color.opacity(0.14), in: Capsule())
    }
}
