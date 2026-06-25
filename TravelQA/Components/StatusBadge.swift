import SwiftUI

struct StatusBadge: View {
    let status: TestStatus

    var body: some View {
        Label(status.rawValue, systemImage: status.iconName)
            .font(.caption.weight(.semibold))
            .foregroundStyle(status.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(status.color.opacity(0.12), in: Capsule())
    }
}
