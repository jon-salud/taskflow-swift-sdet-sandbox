# Security Policy

## Educational / Intentional-Bug Disclaimer
`TaskFlowMobile` includes **intentional opt-in bug modes** (such as `sensitive-log-leak`, `cross-tenant-deeplink`, and `auth-expiry`) strictly for hands-on QA and test-automation training. All test-only launch arguments (`-ui-testing`, `-reset-state`), `TASKFLOW_BUG_MODES`, and `BugModeSheet` are wrapped in `#if DEBUG` so Release builds compile without test backdoors. Never copy intentional-bug patterns into production software.

## Reporting Issues
To report an unintended vulnerability or security issue in this template repository, email **me@jonsalud.net** with reproduction steps and expected behavior.
