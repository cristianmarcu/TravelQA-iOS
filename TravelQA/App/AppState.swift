import Foundation
import Combine

final class AppState: ObservableObject {
    @Published private(set) var testSuites: [TestSuite]
    @Published private(set) var bugReports: [BugReport]

    private let persistenceService: UserDefaultsPersistenceService

    init(persistenceService: UserDefaultsPersistenceService = UserDefaultsPersistenceService()) {
        self.persistenceService = persistenceService
        self.testSuites = persistenceService.loadTestSuites() ?? SampleData.testSuites
        self.bugReports = persistenceService.loadBugReports() ?? SampleData.bugReports
    }

    var allTestCases: [TestCase] {
        testSuites.flatMap(\.testCases)
    }

    var dashboardMetrics: [QAMetric] {
        [
            QAMetric(
                title: "Total Test Cases",
                value: "\(allTestCases.count)",
                subtitle: "Across \(testSuites.count) suites",
                systemImage: "list.bullet.clipboard"
            ),
            QAMetric(
                title: "Passed Tests",
                value: "\(allTestCases.filter { $0.status == .passed }.count)",
                subtitle: "Ready for regression",
                systemImage: "checkmark.seal"
            ),
            QAMetric(
                title: "Failed Tests",
                value: "\(allTestCases.filter { $0.status == .failed }.count)",
                subtitle: "Needs investigation",
                systemImage: "xmark.octagon"
            ),
            QAMetric(
                title: "Blocked Tests",
                value: "\(allTestCases.filter { $0.status == .blocked }.count)",
                subtitle: "Waiting on scope",
                systemImage: "hand.raised"
            ),
            QAMetric(
                title: "Open Bugs",
                value: "\(bugReports.filter { $0.status == .open }.count)",
                subtitle: "Active defects",
                systemImage: "exclamationmark.bubble"
            ),
            QAMetric(
                title: "Critical / High",
                value: "\(bugReports.filter { $0.severity == .critical || $0.severity == .high }.count)",
                subtitle: "Priority review",
                systemImage: "flame"
            )
        ]
    }

    func suite(withID id: String) -> TestSuite? {
        testSuites.first { $0.id == id }
    }

    func testCase(withID id: String) -> TestCase? {
        allTestCases.first { $0.id == id }
    }

    func bugReport(withID id: String) -> BugReport? {
        bugReports.first { $0.id == id }
    }

    func updateTestCaseStatus(testCaseID: String, status: TestStatus) {
        guard let suiteIndex = testSuites.firstIndex(where: { suite in
            suite.testCases.contains { $0.id == testCaseID }
        }),
        let testCaseIndex = testSuites[suiteIndex].testCases.firstIndex(where: { $0.id == testCaseID }) else {
            return
        }

        testSuites[suiteIndex].testCases[testCaseIndex].status = status
        persistenceService.saveTestSuites(testSuites)
    }

    func addBugReport(_ bugReport: BugReport) {
        bugReports.insert(bugReport, at: 0)
        persistenceService.saveBugReports(bugReports)
    }

    func updateBugStatus(bugID: String, status: BugStatus) {
        guard let bugIndex = bugReports.firstIndex(where: { $0.id == bugID }) else {
            return
        }

        bugReports[bugIndex].status = status
        persistenceService.saveBugReports(bugReports)
    }

    func deleteBugReports(at offsets: IndexSet) {
        for offset in offsets.sorted(by: >) {
            bugReports.remove(at: offset)
        }
        persistenceService.saveBugReports(bugReports)
    }

    func deleteBugReport(id: String) {
        bugReports.removeAll { $0.id == id }
        persistenceService.saveBugReports(bugReports)
    }
}
