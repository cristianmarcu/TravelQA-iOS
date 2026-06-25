import SwiftUI

struct TravelQATabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                DashboardView()
            }
            .tabItem {
                Label("Dashboard", systemImage: "chart.bar.xaxis")
            }

            NavigationStack {
                TestSuitesView()
            }
            .tabItem {
                Label("Test Suites", systemImage: "checklist")
            }

            NavigationStack {
                BugsView()
            }
            .tabItem {
                Label("Bugs", systemImage: "ladybug")
            }

            NavigationStack {
                AboutView()
            }
            .tabItem {
                Label("About", systemImage: "person.text.rectangle")
            }
        }
    }
}
