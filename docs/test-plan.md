# Microsoft Entra onboarding flow test plan

## Scope

The current lab uses Microsoft Forms to collect synthetic onboarding data, Power Automate to create a Microsoft Entra user, and a dynamic Help Desk security group to evaluate department-based membership.

This plan separates the behavior documented in the original walkthrough from additional cases that still need to be executed. A test case is not considered passed until a fresh Power Automate run and the resulting Entra directory state have been recorded.

## Test cases

| ID | Scenario | Expected result | Current evidence/status |
| --- | --- | --- | --- |
| ONB-01 | New hire with Department = Help Desk | One user is created with the submitted department; the user appears in the Help Desk dynamic group after evaluation completes. | Original walkthrough describes this path. Capture a fresh run and membership check. |
| ONB-02 | New hire with a different department | One user is created with the submitted department; the user is not a member of the Help Desk group after evaluation completes. | Not evidenced in the original walkthrough. |
| ONB-03 | Same Forms response submitted twice | No duplicate Entra account is created. The second attempt is detected or fails with a clear, recorded reason. | Gap: the current walkthrough does not document a duplicate-request guard. |
| ONB-04 | UPN already exists before the form is submitted | The flow does not create a second account; the failed Create user action is recorded and surfaced for review. | Not evidenced. Add an explicit error-handling path before production use. |
| ONB-05 | Required form field is blank or malformed | The request is rejected before account creation, or the flow records a validation failure without creating a partial account. | Not evidenced. Confirm which fields Forms marks as required and add flow-side validation. |
| ONB-06 | Dynamic group evaluation is delayed | The user record is checked first; membership is rechecked after Entra finishes processing rather than treating a pending result as a failure. | Setup guide explains the processing delay. Capture timestamps and final membership state. |
| ONB-07 | Entra connector permission or transient service failure | The flow run records the failed action and does not report onboarding as complete. A retry must not create a duplicate. | Not evidenced. Add error handling and retry review. |
| ONB-08 | Unsupported department value | The request is routed to a documented exception path or rejected; it is not silently assigned an unintended group. | Not evidenced. Define an approved department-to-access mapping. |
| ONB-09 | Offboarding or account disablement | A separate offboarding process disables/removes access and records the result. | Out of scope for this onboarding flow; build and test as a separate workflow. |

## Test execution sequence

1. Use a dedicated non-production tenant and synthetic users only.
2. Record the flow name, run timestamp, and test case ID.
3. Submit one form response at a time.
4. Inspect each Power Automate action result, especially Create user.
5. Confirm the Entra user exists and the Department attribute matches the submitted test value.
6. Wait for dynamic group evaluation, then verify Help Desk membership.
7. For negative cases, confirm both the expected failure/absence and the absence of unintended accounts or group memberships.
8. Save redacted screenshots or exported run details using the evidence template.

## Postcondition verification

Use scripts/Verify-EntraOnboarding.ps1 to check the resulting Entra user department and Help Desk group membership with read-only Microsoft Graph permissions. This verifies directory state; it does not replace review of the Power Automate run history.

## Production-readiness gaps

Before adapting this lab for real onboarding, implement and test:

- An approval step and an authoritative source for department data.
- Duplicate-response and existing-UPN checks.
- Validation for missing or unsupported fields.
- Explicit error handling, notifications, and retry behavior.
- Separate offboarding and access-removal workflows.
- Least-privilege connector permissions and documented ownership of the flow.
