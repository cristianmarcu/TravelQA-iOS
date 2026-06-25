import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var appState: AppState

    private let activities = [
        "Reviewed relaunch behavior for draft trip planning.",
        "Validated search empty states and filter feedback.",
        "Logged reproducible issue for stale Favorites state.",
        "Confirmed login form validation for required fields."
    ]

    private let focusAreas = [
        ("Regression coverage", "Keep core travel flows stable after UI changes.", "arrow.triangle.2.circlepath"),
        ("Mobile UX validation", "Check form feedback, empty states, and touch targets.", "iphone"),
        ("Relaunch persistence", "Verify user work survives app lifecycle changes.", "clock.arrow.circlepath"),
        ("Bug reproducibility", "Capture clear steps, impact, and environment details.", "doc.text.magnifyingglass")
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("TravelQA")
                        .font(.largeTitle.bold())

                    Text("A local QA companion for structured mobile product testing.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 12)], spacing: 12) {
                    ForEach(appState.dashboardMetrics) { metric in
                        MetricCard(metric: metric)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    SectionHeader("Recent QA activity", subtitle: "Readable testing notes from seeded Phase 1 data.")

                    VStack(spacing: 10) {
                        ForEach(activities, id: \.self) { activity in
                            Label(activity, systemImage: "checkmark.circle")
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(.background, in: RoundedRectangle(cornerRadius: 8))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(.quaternary, lineWidth: 1)
                                }
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    SectionHeader("Focus areas")

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 12)], spacing: 12) {
                        ForEach(focusAreas, id: \.0) { area in
                            FocusAreaCard(title: area.0, description: area.1, iconName: area.2)
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Dashboard")
    }
}

private struct FocusAreaCard: View {
    let title: String
    let description: String
    let iconName: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: iconName)
                .font(.title3)
                .foregroundStyle(.tint)

            Text(title)
                .font(.subheadline.weight(.semibold))

            Text(description)
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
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
        DashboardView()
            .environmentObject(AppState())
    }
}
