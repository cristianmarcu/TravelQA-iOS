import SwiftUI

struct TestCaseDetailView: View {
    @EnvironmentObject private var appState: AppState
    let testCaseID: String

    private var testCase: TestCase? {
        appState.testCase(withID: testCaseID)
    }

    private var selectedStatus: Binding<TestStatus> {
        Binding(
            get: { testCase?.status ?? .notRun },
            set: { appState.updateTestCaseStatus(testCaseID: testCaseID, status: $0) }
        )
    }

    var body: some View {
        Group {
            if let testCase {
                List {
                    Section {
                        VStack(alignment: .leading, spacing: 14) {
                            Text(testCase.title)
                                .font(.title2.bold())
                                .foregroundStyle(.primary)

                            StatusBadge(status: testCase.status)
                        }
                        .padding(.vertical, 4)
                    }

                    Section("Status") {
                        Picker("Status", selection: selectedStatus) {
                            ForEach(TestStatus.allCases) { status in
                                Text(status.rawValue).tag(status)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    Section("Details") {
                        InfoRow(title: "Feature", value: testCase.feature)
                        InfoRow(title: "Priority", value: testCase.priority)
                    }

                    Section("Steps") {
                        ForEach(Array(testCase.steps.enumerated()), id: \.offset) { index, step in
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
                        Text(testCase.expectedResult)
                            .font(.body)
                    }

                    Section("QA Notes") {
                        Text(testCase.notes)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                }
            } else {
                EmptyStateView(
                    title: "Test case unavailable",
                    message: "This test case could not be found.",
                    systemImage: "exclamationmark.triangle"
                )
            }
        }
        .navigationTitle("Test Case")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        TestCaseDetailView(testCaseID: SampleData.testSuites[0].testCases[0].id)
            .environmentObject(AppState())
    }
}
