# Changelog

All notable changes to this sandbox template follow Keep a Changelog conventions.

## [1.0.0] - 2026-12-23
### Added
- `TaskFlowMobile` SwiftUI app reused from `taskflow-mobile-sandbox` with `#if DEBUG`-guarded `-ui-testing`, `-reset-state`, and `TASKFLOW_BUG_MODES` hooks.
- `TaskIdValidator.swift` and Swift Testing unit tests (`TaskFlowMobileTests`).
- `TaskFlowMobileUITests` with `BaseUITestCase`, `LoginScreen`, `TasksScreen` (`XCTContext.runActivity`, `#filePath`/`#line`), `LoginUITests`, and `SmokeUITests` (`XCTestCase`).
- `Smoke.xctestplan`, `Regression.xctestplan`, `scripts/doctor.sh`, `scripts/audit-r3.sh`, and GitHub Actions macOS CI workflow.
