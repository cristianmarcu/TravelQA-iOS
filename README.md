# TravelQA iOS

A local QA companion app that connects manual testing experience with native iOS development.

## Project Overview

TravelQA is a native SwiftUI portfolio app for testers, junior developers, and product teams who want a simple way to review test coverage, track test case status, and document bug reports for a travel product.

The app is intentionally local-only. It uses seeded QA data on first launch, then saves status changes and bug report updates on the device with `UserDefaults` and `Codable`.

## Why I Built It

I built TravelQA to show how manual QA experience can translate into iOS product work. The app focuses on real QA workflows: reading test suites, reviewing steps, updating test case results, logging reproducible bugs, and checking whether dashboard metrics reflect current product quality.

This project is also designed to be easy to explain in interviews. It avoids unnecessary backend complexity and keeps the architecture beginner-friendly.

## Features

- Dashboard with live QA metrics
- Test suite list with pass, fail, blocked, and not-run summaries
- Test case detail screens with steps, expected result, and QA notes
- Test case status tracking: Not Run, Passed, Failed, Blocked
- Bugs list with severity and status badges
- Add Bug Report form with validation
- Bug status tracking: Open, In Review, Fixed, Closed
- Bug deletion
- Local persistence after relaunch
- About screen explaining the project scope and technical choices
- Empty states for no bugs and empty test suites

## Tech Stack

- Swift
- SwiftUI
- `TabView`
- `NavigationStack`
- `ObservableObject`
- `EnvironmentObject`
- `UserDefaults`
- `Codable`
- Asset catalogs
- Local-only persistence

No backend, networking, authentication, real user data, Firebase, Core Data, SwiftData, or external packages are used.

## Architecture Overview

TravelQA keeps the app small and readable:

- Models define test suites, test cases, bug reports, statuses, and dashboard metrics.
- `SampleData` provides initial seeded QA data.
- `AppState` owns the current `testSuites` and `bugReports`.
- Views read shared state through `EnvironmentObject`.
- Updates are made through focused `AppState` methods.
- `UserDefaultsPersistenceService` encodes and decodes local data using `JSONEncoder` and `JSONDecoder`.

This keeps data flow simple: views display state, user actions call `AppState`, and `AppState` saves changes locally.

## Folder Structure

```text
TravelQA/
  App/
    AppState.swift
    TravelQATabView.swift
    UserDefaultsPersistenceService.swift
  Components/
    Badges, metric cards, info rows, empty states
  Features/
    About/
    Bugs/
    Dashboard/
    TestSuites/
  Models/
    TestSuite, TestCase, BugReport, statuses, metrics
  SampleData/
    Seeded QA data
  Assets.xcassets/
    App icon and app assets
docs/
  TESTING_CHECKLIST.md
  INTERVIEW_NOTES.md
Screenshots/
  README.md
```

## Screenshots

| Dashboard | Test Suites |
| --- | --- |
| ![Dashboard showing live QA metrics](Screenshots/01-dashboard.png) | ![Test Suites list showing seeded QA coverage](Screenshots/02-test-suites.png) |
| Live QA metrics for test coverage and bug status. | Suite overview with status summaries for each QA area. |

| Test Suite Detail | Test Case Detail |
| --- | --- |
| ![Test Suite Detail showing summary and test cases](Screenshots/03-test-suite-detail.png) | ![Test Case Detail showing status picker](Screenshots/04-test-case-detail.png) |
| Suite summary with individual test cases. | Test case steps, expected result, notes, and status tracking. |

| Bugs List | Add Bug Report |
| --- | --- |
| ![Bugs list showing defect reports](Screenshots/05-bugs-list.png) | ![Add Bug Report form](Screenshots/06-add-bug-report.png) |
| Defect reports with severity, status, and environment details. | Local bug report creation form with required-field validation. |

| Bug Detail | About |
| --- | --- |
| ![Bug Detail showing status picker](Screenshots/07-bug-detail.png) | ![About screen explaining TravelQA](Screenshots/08-about.png) |
| Repro steps, expected vs actual result, notes, and bug status tracking. | Project scope, tech choices, and local-only positioning. |

## How to Run

1. Open `TravelQA.xcodeproj` in Xcode.
2. Select the `TravelQA` scheme.
3. Choose an iPhone simulator or connected iPhone.
4. Build and run.

Command-line build:

```sh
xcodebuild -project TravelQA.xcodeproj -scheme TravelQA -configuration Debug -destination generic/platform=iOS CODE_SIGNING_ALLOWED=NO build
```

If Xcode cannot write to the default DerivedData location, use:

```sh
xcodebuild -project TravelQA.xcodeproj -scheme TravelQA -configuration Debug -destination generic/platform=iOS -derivedDataPath /tmp/TravelQA-DerivedData CODE_SIGNING_ALLOWED=NO build
```

## Manual Testing Checklist

- Open Dashboard and confirm metrics load.
- Open Test Suites and navigate into a suite.
- Open a test case detail screen.
- Change a test case status.
- Return to the suite and Dashboard to confirm metrics update.
- Open Bugs and review seeded reports.
- Tap plus and verify Add Bug Report validation.
- Save a valid bug report and confirm it appears in the list.
- Change a bug status and confirm Dashboard metrics update.
- Delete a bug report.
- Relaunch the app and confirm saved changes persist.
- Check main screens in light and dark mode.

## What I Learned

- How to structure a small SwiftUI app with tabs and navigation.
- How to share app-wide state with `ObservableObject` and `EnvironmentObject`.
- How to persist simple local data with `UserDefaults` and `Codable`.
- How QA workflows can shape product screens and validation rules.
- How to keep an iOS portfolio project focused, explainable, and buildable.

## Future Improvements

- Search and filtering for bug reports.
- Editable bug report fields.
- Test suite creation.
- Exportable QA summaries.
- Unit tests for persistence and metric calculations.
- UI tests for add/edit/delete flows.
- Backend sync only if collaboration becomes a real requirement.
