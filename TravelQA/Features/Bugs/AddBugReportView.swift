import SwiftUI

struct AddBugReportView: View {
    @EnvironmentObject private var appState: AppState
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var severity: BugSeverity = .medium
    @State private var status: BugStatus = .open
    @State private var environment = ""
    @State private var stepsText = ""
    @State private var expectedResult = ""
    @State private var actualResult = ""
    @State private var notes = ""

    private var steps: [String] {
        stepsText
            .split(whereSeparator: \.isNewline)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !actualResult.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !steps.isEmpty
    }

    var body: some View {
        Form {
            Section("Summary") {
                TextField("Title", text: $title)

                Picker("Severity", selection: $severity) {
                    ForEach(BugSeverity.allCases) { severity in
                        Text(severity.rawValue).tag(severity)
                    }
                }

                Picker("Status", selection: $status) {
                    ForEach(BugStatus.allCases) { status in
                        Text(status.rawValue).tag(status)
                    }
                }
            }

            Section("Environment") {
                TextField("Device, iOS version, build", text: $environment, axis: .vertical)
                    .lineLimit(2...4)
            }

            Section("Steps to Reproduce") {
                TextField("One step per line", text: $stepsText, axis: .vertical)
                    .lineLimit(4...8)
            }

            Section("Expected Result") {
                TextField("What should happen?", text: $expectedResult, axis: .vertical)
                    .lineLimit(2...5)
            }

            Section("Actual Result") {
                TextField("What actually happened?", text: $actualResult, axis: .vertical)
                    .lineLimit(2...5)
            }

            Section("Notes") {
                TextField("Optional QA notes", text: $notes, axis: .vertical)
                    .lineLimit(2...5)
            }
        }
        .navigationTitle("Add Bug")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }

            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    saveBug()
                }
                .disabled(!canSave)
            }
        }
    }

    private func saveBug() {
        let bugReport = BugReport(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            severity: severity,
            status: status,
            environment: environment.trimmingCharacters(in: .whitespacesAndNewlines),
            stepsToReproduce: steps,
            expectedResult: expectedResult.trimmingCharacters(in: .whitespacesAndNewlines),
            actualResult: actualResult.trimmingCharacters(in: .whitespacesAndNewlines),
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines)
        )

        appState.addBugReport(bugReport)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        AddBugReportView()
            .environmentObject(AppState())
    }
}
