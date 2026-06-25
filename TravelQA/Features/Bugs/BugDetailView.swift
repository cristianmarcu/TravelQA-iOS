import SwiftUI

struct BugDetailView: View {
    @EnvironmentObject private var appState: AppState
    @Environment(\.dismiss) private var dismiss
    let bugID: String

    private var bug: BugReport? {
        appState.bugReport(withID: bugID)
    }

    private var selectedStatus: Binding<BugStatus> {
        Binding(
            get: { bug?.status ?? .open },
            set: { appState.updateBugStatus(bugID: bugID, status: $0) }
        )
    }

    var body: some View {
        Group {
            if let bug {
                List {
                    Section {
                        VStack(alignment: .leading, spacing: 14) {
                            Text(bug.title)
                                .font(.title2.bold())
                                .foregroundStyle(.primary)

                            HStack {
                                SeverityBadge(severity: bug.severity)
                                BugStatusBadge(status: bug.status)
                            }
                        }
                        .padding(.vertical, 4)
                    }

                    Section("Status") {
                        Picker("Status", selection: selectedStatus) {
                            ForEach(BugStatus.allCases) { status in
                                Text(status.rawValue).tag(status)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    Section("Environment") {
                        Text(bug.environment)
                            .font(.body)
                    }

                    Section("Steps to Reproduce") {
                        ForEach(Array(bug.stepsToReproduce.enumerated()), id: \.offset) { index, step in
                            HStack(alignment: .top, spacing: 12) {
                                Text("\(index + 1)")
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(.white)
                                    .frame(width: 24, height: 24)
                                    .background(.tint, in: Circle())

                                Text(step)
                                    .font(.body)
                            }
                            .padding(.vertical, 4)
                        }
                    }

                    Section("Expected Result") {
                        Text(bug.expectedResult)
                    }

                    Section("Actual Result") {
                        Text(bug.actualResult)
                            .foregroundStyle(.primary)
                    }

                    Section("Notes") {
                        Text(bug.notes)
                            .foregroundStyle(.secondary)
                    }
                }
            } else {
                EmptyStateView(
                    title: "Bug unavailable",
                    message: "This bug report could not be found.",
                    systemImage: "exclamationmark.triangle"
                )
            }
        }
        .navigationTitle("Bug Detail")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if bug != nil {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .destructive) {
                        appState.deleteBugReport(id: bugID)
                        dismiss()
                    } label: {
                        Image(systemName: "trash")
                    }
                    .accessibilityLabel("Delete bug report")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        BugDetailView(bugID: SampleData.bugReports[0].id)
            .environmentObject(AppState())
    }
}
