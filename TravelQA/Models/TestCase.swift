import Foundation

struct TestCase: Identifiable, Codable {
    let id: String
    let title: String
    let feature: String
    let priority: String
    var status: TestStatus
    let steps: [String]
    let expectedResult: String
    let notes: String

    init(
        id: String,
        title: String,
        feature: String,
        priority: String,
        status: TestStatus,
        steps: [String],
        expectedResult: String,
        notes: String
    ) {
        self.id = id
        self.title = title
        self.feature = feature
        self.priority = priority
        self.status = status
        self.steps = steps
        self.expectedResult = expectedResult
        self.notes = notes
    }
}
