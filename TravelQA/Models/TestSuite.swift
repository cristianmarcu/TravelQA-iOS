import Foundation

struct TestSuite: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let qualityFocus: String
    var testCases: [TestCase]

    init(
        id: String,
        name: String,
        description: String,
        qualityFocus: String,
        testCases: [TestCase]
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.qualityFocus = qualityFocus
        self.testCases = testCases
    }

    func count(for status: TestStatus) -> Int {
        testCases.filter { $0.status == status }.count
    }
}
