import SwiftUI

struct TestSuiteDetailView: View {
    @EnvironmentObject private var appState: AppState
    let suiteID: String

    private var suite: TestSuite? {
        appState.suite(withID: suiteID)
    }

    var body: some View {
        Group {
            if let suite {
                List {
                    Section {
                        VStack(alignment: .leading, spacing: 12) {
                            Text(suite.description)
                                .font(.body)
                                .foregroundStyle(.secondary)

                            Text(suite.qualityFocus)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.tint)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.accentColor.opacity(0.12), in: Capsule())
                        }
                        .padding(.vertical, 4)
                    }

                    Section("Summary") {
                        HStack(spacing: 8) {
                            SummaryPill(title: "Pass", value: suite.count(for: .passed), color: .green)
                            SummaryPill(title: "Fail", value: suite.count(for: .failed), color: .red)
                            SummaryPill(title: "Block", value: suite.count(for: .blocked), color: .orange)
                            SummaryPill(title: "Open", value: suite.count(for: .notRun), color: .secondary)
                        }
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                    }

                    Section("Test Cases") {
                        if suite.testCases.isEmpty {
                            EmptyStateView(
                                title: "No test cases",
                                message: "This suite does not have test coverage yet.",
                                systemImage: "checklist.unchecked"
                            )
                        } else {
                            ForEach(suite.testCases) { testCase in
                                NavigationLink {
                                    TestCaseDetailView(testCaseID: testCase.id)
                                } label: {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(testCase.title)
                                            .font(.headline)
                                            .foregroundStyle(.primary)

                                        Text(testCase.feature)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)

                                        StatusBadge(status: testCase.status)
                                    }
                                    .padding(.vertical, 6)
                                }
                            }
                        }
                    }
                }
            } else {
                EmptyStateView(
                    title: "Suite unavailable",
                    message: "This test suite could not be found.",
                    systemImage: "exclamationmark.triangle"
                )
            }
        }
        .navigationTitle(suite?.name ?? "Test Suite")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        TestSuiteDetailView(suiteID: SampleData.testSuites[0].id)
            .environmentObject(AppState())
    }
}
