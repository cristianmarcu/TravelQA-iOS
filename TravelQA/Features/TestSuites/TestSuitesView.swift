import SwiftUI

struct TestSuitesView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        List {
            Section {
                ForEach(appState.testSuites) { suite in
                    NavigationLink {
                        TestSuiteDetailView(suiteID: suite.id)
                    } label: {
                        TestSuiteCard(suite: suite)
                    }
                    .buttonStyle(.plain)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                    .listRowBackground(Color.clear)
                }
            } header: {
                Text("Seeded QA coverage")
            }
        }
        .listStyle(.plain)
        .background(Color(.systemGroupedBackground))
        .scrollContentBackground(.hidden)
        .navigationTitle("Test Suites")
    }
}

private struct TestSuiteCard: View {
    let suite: TestSuite

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .firstTextBaseline) {
                    Text(suite.name)
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Spacer()

                    Text("\(suite.testCases.count) cases")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                }

                Text(suite.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Text(suite.qualityFocus)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tint)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.accentColor.opacity(0.12), in: Capsule())

            HStack(spacing: 8) {
                SummaryPill(title: "Pass", value: suite.count(for: .passed), color: .green)
                SummaryPill(title: "Fail", value: suite.count(for: .failed), color: .red)
                SummaryPill(title: "Block", value: suite.count(for: .blocked), color: .orange)
                SummaryPill(title: "Open", value: suite.count(for: .notRun), color: .secondary)
            }
        }
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(.quaternary, lineWidth: 1)
        }
    }
}

struct SummaryPill: View {
    let title: String
    let value: Int
    let color: Color

    var body: some View {
        VStack(spacing: 2) {
            Text("\(value)")
                .font(.subheadline.weight(.bold))
            Text(title)
                .font(.caption2.weight(.semibold))
        }
        .foregroundStyle(color)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(color.opacity(0.10), in: RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    NavigationStack {
        TestSuitesView()
            .environmentObject(AppState())
    }
}
