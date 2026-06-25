import SwiftUI

struct AboutView: View {
    private let points = [
        ("Local QA companion", "TravelQA helps organize test suites, test cases, and bug reports for a travel product."),
        ("QA + iOS development", "The app connects manual testing experience with native SwiftUI implementation."),
        ("Phase 2 scope", "This version supports local persistence, status updates, and bug report creation."),
        ("UserDefaults + Codable", "Test suites and bug reports are encoded locally with simple Swift models."),
        ("No backend", "There is no networking, authentication, Firebase, backend service, or real user data."),
        ("Portfolio focus", "The goal is to show QA mindset, structured thinking, and mobile product quality.")
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 10) {
                    Image(systemName: "checkmark.shield")
                        .font(.largeTitle)
                        .foregroundStyle(.tint)

                    Text("About TravelQA")
                        .font(.largeTitle.bold())

                    Text("A SwiftUI portfolio app built to show how QA experience translates into thoughtful iOS product work.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 12) {
                    SectionHeader("What this app demonstrates")

                    ForEach(points, id: \.0) { point in
                        AboutPointCard(title: point.0, description: point.1)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    SectionHeader("Built with")

                    Label("SwiftUI navigation, lists, forms, badges, UserDefaults, and Codable", systemImage: "swift")
                        .font(.subheadline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.background, in: RoundedRectangle(cornerRadius: 8))
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(.quaternary, lineWidth: 1)
                        }
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("About")
    }
}

private struct AboutPointCard: View {
    let title: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)

            Text(description)
                .font(.subheadline)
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
        AboutView()
    }
}
