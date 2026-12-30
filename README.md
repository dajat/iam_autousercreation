# Automated onboarding with Microsoft Entra ID

An early IAM lab that uses Microsoft Forms and Power Automate to create a new-hire account in Microsoft Entra ID. Entra evaluates the user’s department and adds eligible users to a dynamic Help Desk security group.

~~~text
Microsoft Forms → Power Automate → Entra user record → Dynamic group membership
~~~

## What this demonstrates

- **Workflow automation.** A form submission triggers a flow that maps input to directory attributes and creates the account.
- **Policy-driven access.** A directory rule evaluates group membership from the user’s department. Account creation and group membership can be checked independently.
- **Operational troubleshooting.** Start with flow run history, confirm the account and its attributes in Entra, then check the group’s membership processing status.

## Test cases and evidence

The repository now includes a test plan for positive, negative, duplicate-submission, missing-data, and connector-failure scenarios. The original walkthrough documents the Help Desk happy path; the additional scenarios still require fresh execution in a test tenant.

- [Onboarding test plan](docs/test-plan.md)
- [Redacted test evidence template](docs/test-evidence-template.md)
- [Setup guide and original validation checklist](docs/setup-guide.md)

A read-only Microsoft Graph PowerShell verifier is available at scripts/Verify-EntraOnboarding.ps1. It checks a synthetic user's department and Help Desk group membership after dynamic group processing. It does not verify the Power Automate run itself.

Install the Microsoft Graph PowerShell SDK and run the verifier with a test UPN and the Help Desk group object ID:

~~~powershell
Install-Module Microsoft.Graph -Scope CurrentUser
./scripts/Verify-EntraOnboarding.ps1 -UserPrincipalName "synthetic-user@your-test-tenant.example" -ExpectedDepartment "Help Desk" -HelpDeskGroupId "YOUR_HELP_DESK_GROUP_OBJECT_ID" -ExpectedMembership Present
~~~

The verifier requests read-only User.Read.All and GroupMember.Read.All scopes. Use synthetic test accounts and do not record passwords, access tokens, or unredacted directory payloads.

## Production-readiness gaps

Before using this pattern for real onboarding, add a request approval step, source department from an approved record, and handle duplicate requests safely. Treat account recovery and offboarding as separate workflows with their own validation. The test plan lists these gaps and the evidence required before claiming the scenarios are verified.

[Related project: Entra ID to Okta SAML federation](https://github.com/dajat/iam_federation)
