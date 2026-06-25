import SwiftUI

struct BugsView: View {
    @EnvironmentObject private var appState: AppState
    @State private var isShowingAddBug = false

    var body: some View {
        List {
            if appState.bugReports.isEmpty {
                EmptyStateView(
                    title: "No bug reports",
                    message: "Use the add button to capture the next reproducible issue.",
                    systemImage: "ladybug"
                )
                .listRowSeparator(.hidden)
            } else {
                Section {
                    ForEach(appState.bugReports) { bug in
                        NavigationLink {
                            BugDetailView(bugID: bug.id)
                        } label: {
                            BugCard(bug: bug)
                        }
                        .buttonStyle(.plain)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                        .listRowBackground(Color.clear)
                    }
                    .onDelete(perform: appState.deleteBugReports)
                } header: {
                    Text("Defect reports")
                }
            }
        }
        .listStyle(.plain)
        .background(Color(.systemGroupedBackground))
        .scrollContentBackground(.hidden)
        .navigationTitle("Bugs")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isShowingAddBug = true
                } label: {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("Add bug report")
            }
        }
        .sheet(isPresented: $isShowingAddBug) {
            NavigationStack {
                AddBugReportView()
                    .environmentObject(appState)
            }
        }
    }
}

private struct BugCard: View {
    let bug: BugReport

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(bug.title)
                .font(.headline)
                .foregroundStyle(.primary)

            HStack {
                SeverityBadge(severity: bug.severity)
                BugStatusBadge(status: bug.status)
            }

            Label(bug.environment, systemImage: "iphone")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(bug.actualResult)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(.quaternary, lineWidth: 1)
        }
    }
}

#Preview {
    NavigationStack {
        BugsView()
            .environmentObject(AppState())
    }
}
