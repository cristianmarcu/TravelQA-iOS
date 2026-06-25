# TravelQA Interview Notes

## Why I Built This Project

TravelQA was built as a focused portfolio app that connects manual QA experience with native iOS development. Instead of building a generic demo app, I chose a QA workflow because it reflects practical product testing work: test cases, bug reports, reproducible steps, severity, status, and dashboard summaries.

## How It Connects QA Experience With iOS Development

The app turns QA concepts into iOS screens. Test suites become list and detail views, test cases have status tracking, bugs have severity and workflow status, and the Dashboard summarizes the current quality picture. This shows both testing judgment and SwiftUI implementation.

## How SwiftUI Is Used

TravelQA uses `TabView` for the four main areas: Dashboard, Test Suites, Bugs, and About. It uses `NavigationStack` for list-to-detail flows. Forms, lists, cards, badges, pickers, and toolbar buttons are built with SwiftUI components.

## Why AppState / ObservableObject / EnvironmentObject Were Used

`AppState` is the single place that owns app data. It conforms to `ObservableObject` so SwiftUI views refresh when data changes. `EnvironmentObject` lets screens access the same shared state without manually passing it through every view.

This keeps the app beginner-friendly while still demonstrating real state management.

## How UserDefaults + Codable Persistence Works

The models conform to `Codable`. When test suites or bug reports change, `UserDefaultsPersistenceService` encodes the arrays with `JSONEncoder` and saves the data in `UserDefaults`. On app startup, `AppState` tries to decode saved data with `JSONDecoder`. If no saved data exists, it falls back to `SampleData`.

This is appropriate for a small local-only portfolio app. It avoids backend complexity while still demonstrating persistence.

## How Test Case Status Updates Work

The Test Case Detail screen displays the current status and a segmented picker. When the user changes the picker, the view calls `AppState.updateTestCaseStatus`. `AppState` finds the matching test case inside its suite, updates the status, and saves the updated test suite array.

Because Dashboard metrics and suite summaries are computed from `AppState`, they update from the current data.

## How Bug Report Creation Works

The Bugs tab has a plus button that opens `AddBugReportView` as a sheet. The form collects title, severity, status, environment, steps, expected result, actual result, and notes.

Validation requires title, actual result, and at least one step. Steps are entered as multiline text and split by line when saving. A new `BugReport` is created locally, added through `AppState`, and persisted with `UserDefaults`.

## Local vs Production Backend

Local in this project:

- Seeded test suites and bug reports
- Test status updates
- Bug status updates
- Bug creation and deletion
- Persistence with `UserDefaults`

Would likely require a backend in production:

- Team collaboration
- User accounts
- Shared bug databases
- Attachments
- Audit history
- Cross-device sync
- Role-based permissions
- Notifications

## How QA Mindset Influenced the App

The app is organized around QA workflows instead of visual novelty. It emphasizes reproducible steps, expected vs actual results, status visibility, severity, empty states, validation, and relaunch persistence. These are all areas a QA tester naturally thinks about when reviewing a product.

## Tradeoffs

- `UserDefaults` is simple and explainable, but not ideal for large datasets.
- The app is local-only, so it does not support collaboration.
- Test suites are seeded and not editable yet.
- Bug reports can be added and deleted, but existing bug details are not fully editable.
- There are no automated tests yet.

## What I Would Improve Next

- Add unit tests for metric calculations and persistence.
- Add UI tests for status updates and bug creation.
- Add search and filters for Bugs.
- Add edit support for bug report fields.
- Add test suite creation.
- Add exportable QA summaries.
- Consider backend sync only if multi-user collaboration becomes part of the goal.
