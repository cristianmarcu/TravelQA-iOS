import Foundation

enum SampleData {
    static let testSuites: [TestSuite] = [
        TestSuite(
            id: "suite-login-flow",
            name: "Login Flow",
            description: "Validates sign-in states, form feedback, and session behavior for a travel planning app.",
            qualityFocus: "Authentication UX",
            testCases: [
                TestCase(
                    id: "case-login-valid-traveler",
                    title: "Valid traveler can log in",
                    feature: "Login",
                    priority: "High",
                    status: .passed,
                    steps: [
                        "Open the app on the login screen.",
                        "Enter a valid email and password.",
                        "Tap the Log In button."
                    ],
                    expectedResult: "The user reaches the dashboard and sees their saved trips.",
                    notes: "Covers the primary happy path and first impression after launch."
                ),
                TestCase(
                    id: "case-login-invalid-password-error",
                    title: "Invalid password shows helpful error",
                    feature: "Login",
                    priority: "High",
                    status: .failed,
                    steps: [
                        "Enter a registered email.",
                        "Enter an incorrect password.",
                        "Tap the Log In button."
                    ],
                    expectedResult: "An inline error explains that the credentials are incorrect.",
                    notes: "Error appears, but copy is too generic for a user-facing travel product."
                ),
                TestCase(
                    id: "case-login-empty-fields-disabled",
                    title: "Empty fields keep button disabled",
                    feature: "Login",
                    priority: "Medium",
                    status: .passed,
                    steps: [
                        "Open the login screen.",
                        "Leave email and password empty.",
                        "Review the Log In button state."
                    ],
                    expectedResult: "The Log In button remains disabled until required fields are completed.",
                    notes: "Prevents avoidable validation errors."
                )
            ]
        ),
        TestSuite(
            id: "suite-destination-search",
            name: "Destination Search",
            description: "Checks search relevance, empty states, and filter behavior for destination discovery.",
            qualityFocus: "Search confidence",
            testCases: [
                TestCase(
                    id: "case-search-matching-destinations",
                    title: "Search returns matching destination cards",
                    feature: "Destination Search",
                    priority: "High",
                    status: .passed,
                    steps: [
                        "Open Destination Search.",
                        "Search for Paris.",
                        "Review the destination results."
                    ],
                    expectedResult: "Paris and nearby travel ideas appear with clear names and images.",
                    notes: "Important for user trust in discovery results."
                ),
                TestCase(
                    id: "case-search-no-result-empty-state",
                    title: "No-result search shows empty state",
                    feature: "Destination Search",
                    priority: "Medium",
                    status: .passed,
                    steps: [
                        "Open Destination Search.",
                        "Enter a random string with no known destination.",
                        "Submit the search."
                    ],
                    expectedResult: "A friendly empty state appears with a suggestion to try another term.",
                    notes: "Prevents dead-end UX."
                ),
                TestCase(
                    id: "case-search-budget-filter-persists",
                    title: "Budget filter persists during active search",
                    feature: "Destination Search",
                    priority: "Medium",
                    status: .blocked,
                    steps: [
                        "Search for beach destinations.",
                        "Apply the Budget filter.",
                        "Navigate to a result and return."
                    ],
                    expectedResult: "The selected filter remains active until the search is reset.",
                    notes: "Blocked until the filter chip interaction is finalized."
                )
            ]
        ),
        TestSuite(
            id: "suite-favorites-flow",
            name: "Favorites Flow",
            description: "Validates saving, removing, and reviewing favorite destinations.",
            qualityFocus: "Saved content",
            testCases: [
                TestCase(
                    id: "case-favorites-save-destination",
                    title: "Favorite icon saves destination",
                    feature: "Favorites",
                    priority: "High",
                    status: .passed,
                    steps: [
                        "Open a destination detail screen.",
                        "Tap the favorite icon.",
                        "Open the Favorites tab."
                    ],
                    expectedResult: "The selected destination appears in Favorites.",
                    notes: "Simple flow that demonstrates expected mobile behavior."
                ),
                TestCase(
                    id: "case-favorites-remove-updates-list",
                    title: "Removing favorite updates list immediately",
                    feature: "Favorites",
                    priority: "Medium",
                    status: .failed,
                    steps: [
                        "Open Favorites.",
                        "Remove a saved destination.",
                        "Observe the list state."
                    ],
                    expectedResult: "The removed destination disappears without needing to relaunch.",
                    notes: "Current issue looks like stale list state after removal."
                ),
                TestCase(
                    id: "case-favorites-empty-state-clear",
                    title: "Empty Favorites state is clear",
                    feature: "Favorites",
                    priority: "Low",
                    status: .notRun,
                    steps: [
                        "Remove all saved destinations.",
                        "Open Favorites.",
                        "Review the empty state."
                    ],
                    expectedResult: "The app explains how to add destinations to Favorites.",
                    notes: "Good candidate for a quick exploratory pass."
                )
            ]
        ),
        TestSuite(
            id: "suite-trip-planning-flow",
            name: "Trip Planning Flow",
            description: "Covers trip creation, day planning, and itinerary review.",
            qualityFocus: "Planning accuracy",
            testCases: [
                TestCase(
                    id: "case-trip-create-weekend",
                    title: "Create new weekend trip",
                    feature: "Trip Planning",
                    priority: "High",
                    status: .passed,
                    steps: [
                        "Tap Create Trip.",
                        "Enter destination, start date, and end date.",
                        "Save the trip."
                    ],
                    expectedResult: "A new trip appears with the correct destination and date range.",
                    notes: "Uses a common weekend travel scenario."
                ),
                TestCase(
                    id: "case-trip-invalid-date-range",
                    title: "Invalid date range shows validation",
                    feature: "Trip Planning",
                    priority: "High",
                    status: .passed,
                    steps: [
                        "Create a new trip.",
                        "Choose an end date before the start date.",
                        "Attempt to save."
                    ],
                    expectedResult: "The app blocks saving and explains the date issue.",
                    notes: "Prevents confusing itinerary data."
                ),
                TestCase(
                    id: "case-trip-itinerary-day-count",
                    title: "Itinerary day count matches dates",
                    feature: "Trip Planning",
                    priority: "Medium",
                    status: .notRun,
                    steps: [
                        "Create a five-day trip.",
                        "Open the itinerary.",
                        "Count the generated day sections."
                    ],
                    expectedResult: "The itinerary shows five day sections.",
                    notes: "Useful regression test after date logic changes."
                )
            ]
        ),
        TestSuite(
            id: "suite-inspiration-generator-flow",
            name: "Inspiration Generator Flow",
            description: "Reviews generated travel ideas, loading states, and fallback messaging.",
            qualityFocus: "Guided discovery",
            testCases: [
                TestCase(
                    id: "case-generator-loading-state",
                    title: "Generator shows loading state",
                    feature: "Inspiration Generator",
                    priority: "Medium",
                    status: .passed,
                    steps: [
                        "Open Inspiration Generator.",
                        "Select a travel mood.",
                        "Tap Generate Ideas."
                    ],
                    expectedResult: "A loading state appears before suggestions are displayed.",
                    notes: "Even local mock data should communicate progress clearly."
                ),
                TestCase(
                    id: "case-generator-useful-context",
                    title: "Generated cards include useful context",
                    feature: "Inspiration Generator",
                    priority: "Medium",
                    status: .passed,
                    steps: [
                        "Generate ideas for a city break.",
                        "Review the suggestion cards.",
                        "Compare titles, tags, and summaries."
                    ],
                    expectedResult: "Each suggestion explains why it matches the selected mood.",
                    notes: "Portfolio-friendly area to show product thinking."
                ),
                TestCase(
                    id: "case-generator-retry-after-failure",
                    title: "Retry action works after failed generation",
                    feature: "Inspiration Generator",
                    priority: "Low",
                    status: .blocked,
                    steps: [
                        "Trigger the failed generation state.",
                        "Tap Retry.",
                        "Review the next state."
                    ],
                    expectedResult: "Retry starts a new generation attempt.",
                    notes: "Blocked because failure simulation is not available in Phase 1."
                )
            ]
        ),
        TestSuite(
            id: "suite-offline-relaunch-persistence-flow",
            name: "Offline / Relaunch Persistence Flow",
            description: "Checks app behavior after backgrounding, relaunching, and using offline states.",
            qualityFocus: "Relaunch persistence",
            testCases: [
                TestCase(
                    id: "case-persistence-draft-survives-relaunch",
                    title: "Draft trip survives app relaunch",
                    feature: "Persistence",
                    priority: "High",
                    status: .failed,
                    steps: [
                        "Start creating a trip.",
                        "Enter destination and dates.",
                        "Force quit and relaunch the app."
                    ],
                    expectedResult: "The draft trip is still available or the app clearly explains that drafts are not saved.",
                    notes: "This connects directly to real QA experience with mobile lifecycle testing."
                ),
                TestCase(
                    id: "case-offline-unavailable-content",
                    title: "Offline state explains unavailable content",
                    feature: "Offline",
                    priority: "Medium",
                    status: .passed,
                    steps: [
                        "Disable network access.",
                        "Open a destination that requires updated content.",
                        "Review the message."
                    ],
                    expectedResult: "The app shows a clear offline message without crashing.",
                    notes: "Phase 1 has no networking, but the QA scenario is useful for portfolio storytelling."
                ),
                TestCase(
                    id: "case-persistence-last-selected-tab",
                    title: "Last selected tab remains after relaunch",
                    feature: "Persistence",
                    priority: "Low",
                    status: .notRun,
                    steps: [
                        "Open the Bugs tab.",
                        "Close and relaunch the app.",
                        "Observe the selected tab."
                    ],
                    expectedResult: "The app restores the last selected tab if persistence is enabled.",
                    notes: "Not implemented yet; good Phase 2 candidate."
                )
            ]
        )
    ]

    static let bugReports: [BugReport] = [
        BugReport(
            id: "bug-favorites-list-not-refreshing",
            title: "Favorites list does not refresh after removing destination",
            severity: .high,
            status: .open,
            environment: "iPhone 15 Simulator, iOS 26.5, Debug build",
            stepsToReproduce: [
                "Open Favorites with at least one saved destination.",
                "Remove a destination from the list.",
                "Stay on the Favorites screen and observe the list."
            ],
            expectedResult: "The destination is removed immediately and the list count updates.",
            actualResult: "The destination remains visible until navigating away and returning.",
            notes: "Likely state refresh issue. Reproducible on every attempt."
        ),
        BugReport(
            id: "bug-invalid-login-error-copy",
            title: "Invalid login error copy is too vague",
            severity: .medium,
            status: .inReview,
            environment: "iPhone 16 Pro Simulator, iOS 26.5, Debug build",
            stepsToReproduce: [
                "Open Login.",
                "Enter a valid email with an incorrect password.",
                "Tap Log In."
            ],
            expectedResult: "The error tells the user that the email or password is incorrect.",
            actualResult: "The app only shows Something went wrong.",
            notes: "Technically functional, but weak UX for recoverability."
        ),
        BugReport(
            id: "bug-draft-trip-lost-force-quit",
            title: "Draft trip is lost after force quit",
            severity: .critical,
            status: .open,
            environment: "Physical iPhone, iOS 26.5, TestFlight build",
            stepsToReproduce: [
                "Create a new trip and enter destination details.",
                "Leave the trip unsaved.",
                "Force quit the app.",
                "Relaunch the app."
            ],
            expectedResult: "The draft is restored or the user receives a clear warning before losing work.",
            actualResult: "All entered trip details are lost without warning.",
            notes: "High user impact because trip planning requires time and intent."
        ),
        BugReport(
            id: "bug-budget-filter-chip-highlighted",
            title: "Budget filter chip remains highlighted after reset",
            severity: .low,
            status: .fixed,
            environment: "iPhone SE Simulator, iOS 26.5, Debug build",
            stepsToReproduce: [
                "Search for beach destinations.",
                "Apply Budget filter.",
                "Tap Reset Filters."
            ],
            expectedResult: "All filter chips return to the inactive state.",
            actualResult: "Budget chip stays highlighted even though results are reset.",
            notes: "Visual state issue fixed in the latest local build."
        )
    ]

    static var allTestCases: [TestCase] {
        testSuites.flatMap(\.testCases)
    }
}
