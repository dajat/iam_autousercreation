# Onboarding test evidence record

Copy this template once per test case in docs/test-evidence/ or your approved evidence location. Use synthetic accounts only.

## Run metadata

- Test case ID:
- Date and time (include timezone):
- Tester:
- Test tenant alias (do not include tenant secrets):
- Power Automate flow name:
- Flow run ID:
- Forms response reference (redacted):
- Result: Not run / Passed / Failed / Blocked

## Synthetic input

- Test UPN (redact personal identifiers):
- Display name (synthetic):
- Department:
- Other required fields present: Yes / No
- Duplicate submission: Yes / No

Do not record temporary passwords, access tokens, client secrets, recovery codes, or full unredacted connector payloads.

## Power Automate result

| Action | Status | Redacted output or screenshot reference | Notes |
| --- | --- | --- | --- |
| When a new response is submitted | | | |
| Get response details | | | |
| Create user | | | |

## Entra postcondition

- User exists: Yes / No / Not checked
- Department matches submitted value: Yes / No / Not checked
- Account enabled as expected: Yes / No / Not checked
- Help Desk membership expected: Present / Absent
- Help Desk membership observed: Present / Absent / Pending / Not checked
- Dynamic group evaluation wait time:
- Verification script result:

## Conclusion

- Expected behavior:
- Actual behavior:
- Pass/fail rationale:
- Follow-up defect or action:
- Evidence file references (redacted):
