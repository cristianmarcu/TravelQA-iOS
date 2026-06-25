import Foundation

struct UserDefaultsPersistenceService {
    private let userDefaults: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func loadTestSuites() -> [TestSuite]? {
        load([TestSuite].self, forKey: "travelQA.testSuites")
    }

    func saveTestSuites(_ testSuites: [TestSuite]) {
        save(testSuites, forKey: "travelQA.testSuites")
    }

    func loadBugReports() -> [BugReport]? {
        load([BugReport].self, forKey: "travelQA.bugReports")
    }

    func saveBugReports(_ bugReports: [BugReport]) {
        save(bugReports, forKey: "travelQA.bugReports")
    }

    private func load<T: Decodable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = userDefaults.data(forKey: key) else {
            return nil
        }

        return try? decoder.decode(type, from: data)
    }

    private func save<T: Encodable>(_ value: T, forKey key: String) {
        guard let data = try? encoder.encode(value) else {
            return
        }

        userDefaults.set(data, forKey: key)
    }
}
