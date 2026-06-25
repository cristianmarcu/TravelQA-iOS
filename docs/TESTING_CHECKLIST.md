# TravelQA Manual Testing Checklist

Use this checklist when reviewing the app manually in the simulator or on a device.

## Dashboard Metrics

- Launch the app.
- Confirm the Dashboard tab opens without errors.
- Confirm Total Test Cases, Passed Tests, Failed Tests, Blocked Tests, Open Bugs, and Critical / High metrics appear.
- Confirm metric cards are readable in portrait orientation.

## Test Suites Navigation

- Open the Test Suites tab.
- Confirm seeded suites appear.
- Confirm each suite card shows name, description, quality focus, case count, and status summary.
- Tap a suite.
- Confirm the Test Suite Detail screen opens.

## Test Case Detail Navigation

- From a suite detail screen, tap a test case.
- Confirm the Test Case Detail screen opens.
- Confirm title, status badge, feature, priority, steps, expected result, and QA notes appear.

## Test Case Status Update

- Open a test case detail screen.
- Change the segmented status picker to a different value.
- Confirm the status badge updates on the detail screen.
- Go back to the suite detail screen.
- Confirm the suite summary count updates.

## Dashboard Metric Update After Status Change

- Change a test case status to Passed, Failed, Blocked, or Not Run.
- Return to the Dashboard tab.
- Confirm the related Dashboard metric updates.

## Bugs List

- Open the Bugs tab.
- Confirm bug reports appear.
- Confirm each bug card shows title, severity, status, environment, and actual result.
- Confirm the empty state appears if all bugs are deleted.

## Add Bug Report Validation

- Tap the plus button on the Bugs tab.
- Try saving with an empty form.
- Confirm Save is disabled.
- Enter only a title.
- Confirm Save is still disabled.
- Add actual result but leave steps empty.
- Confirm Save is still disabled.
- Add at least one step.
- Confirm Save becomes enabled.

## Add Bug Report Save Flow

- Fill in title, severity, status, environment, steps, expected result, actual result, and notes.
- Tap Save.
- Confirm the sheet dismisses.
- Confirm the new bug appears in the Bugs list.
- Open the new bug and verify the details.

## Bug Status Update

- Open a bug detail screen.
- Change the status picker.
- Confirm the status badge updates.
- Return to the Bugs list.
- Confirm the status badge in the list reflects the new value.
- Return to Dashboard and confirm Open Bugs updates when changing to or from Open.

## Bug Deletion

- Delete a bug from the Bugs list using swipe-to-delete.
- Confirm it disappears from the list.
- Add or open another bug and delete it from the detail screen trash button.
- Confirm the app returns to the Bugs list.
- Confirm Dashboard metrics update after deletion.

## Relaunch Persistence

- Change a test case status.
- Add a bug report.
- Change a bug status.
- Delete a bug report.
- Stop and relaunch the app.
- Confirm the changed test status is still saved.
- Confirm the added bug is still present.
- Confirm the changed bug status is still saved.
- Confirm the deleted bug is still deleted.

## Light / Dark Mode Check

- Run the app in light mode.
- Review Dashboard, Test Suites, Test Case Detail, Bugs, Add Bug Report, Bug Detail, and About.
- Switch to dark mode.
- Review the same screens.
- Confirm text, badges, forms, and cards remain readable.
