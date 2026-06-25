import Foundation

struct BugReport: Identifiable, Codable {
    let id: String
    let title: String
    let severity: BugSeverity
    var status: BugStatus
    let environment: String
    let stepsToReproduce: [String]
    let expectedResult: String
    let actualResult: String
    let notes: String

    init(
        id: String = UUID().uuidString,
        title: String,
        severity: BugSeverity,
        status: BugStatus,
        environment: String,
        stepsToReproduce: [String],
        expectedResult: String,
        actualResult: String,
        notes: String
    ) {
        self.id = id
        self.title = title
        self.severity = severity
        self.status = status
        self.environment = environment
        self.stepsToReproduce = stepsToReproduce
        self.expectedResult = expectedResult
        self.actualResult = actualResult
        self.notes = notes
    }
}
