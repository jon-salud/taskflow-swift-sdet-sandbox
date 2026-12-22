# TaskFlow Swift SDET Sandbox

Hands-on Xcode template repository for the **Swift for SDET: Building Native iOS UI Automation** course.

## Training Setup

Use **Use this template** on GitHub to create your own clean repository copy so you can run GitHub Actions macOS CI and adjust settings freely.

### Option 1: Local Mac + Xcode (Recommended)
1. Clone your template copy:
   ```sh
   git clone https://github.com/<your-user>/taskflow-swift-sdet-sandbox.git
   cd taskflow-swift-sdet-sandbox
   ```
2. Run the workstation preflight check:
   ```sh
   bash scripts/doctor.sh
   bash scripts/audit-r3.sh
   ```
3. Open `TaskFlowMobile.xcodeproj` in Xcode.
   - On **Xcode 27+**, launch simulated devices via **Xcode > Open Developer Tool > Device Hub**.
   - On **Xcode 16 and earlier**, use **Simulator**.
   - From the CLI, `xcrun simctl list devices available` works across both.
4. Run the Smoke test plan from Xcode (`Product > Test`) or Terminal (replace `iPhone 17` with an available simulator name from `xcrun simctl list devices available`):
   ```sh
   xcodebuild test \
     -project TaskFlowMobile.xcodeproj \
     -scheme TaskFlowMobile \
     -testPlan Smoke \
     -destination 'platform=iOS Simulator,name=iPhone 17'
   ```

### Option 2: Windows / Linux (GitHub Actions macOS CI PR Fallback)
1. Edit Swift test files, Screen Objects, or `.xctestplan` files in any editor.
2. Push a branch or open a pull request in your template copy.
3. GitHub Actions (`.github/workflows/ios-ci.yml`) runs `scripts/audit-r3.sh`, checks that Release builds exclude `#if DEBUG` hooks, runs `Smoke.xctestplan`, and uploads `.xcresult` artifacts on failure.

## Repository Layout
- `TaskFlowMobile/` - SwiftUI app under test (`#if DEBUG`-guarded `-ui-testing`, `-reset-state`, `TASKFLOW_BUG_MODES`) plus `TaskIdValidator.swift`.
- `TaskFlowMobileTests/` - Unit tests using **Swift Testing** (`@Test`, `#expect`, `#require`).
- `TaskFlowMobileUITests/` - UI tests (`XCTestCase`) with `BaseUITestCase`, `LoginScreen`, `TasksScreen`, and `SmokeUITests` (Xcode `27.2` sets `-module-alias Testing=_Testing_Unavailable` on UI testing bundles in `DarwinProductTypes.xcspec`, so Swift Testing stays in `TaskFlowMobileTests/`).
- `Smoke.xctestplan` / `Regression.xctestplan` - Shared Xcode Test Plans.
- `scripts/doctor.sh` - Workstation preflight separating required checks from optional warnings.
- `scripts/audit-r3.sh` - Static hygiene audit (`#if DEBUG` guards, zero `sleep()`, valid Test Plan JSON, CI gate check).

## License
MIT License. See [LICENSE](LICENSE).
