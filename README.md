# Automated onboarding with Microsoft Entra ID

An early IAM lab that uses Microsoft Forms and Power Automate to create a new-hire account in Microsoft Entra ID. Entra evaluates the user’s department and adds eligible users to a dynamic Help Desk security group.

```text
Microsoft Forms → Power Automate → Entra user record → Dynamic group membership
```

## What this demonstrates

- **Workflow automation.** A form submission triggers a flow that maps input to directory attributes and creates the account.
- **Policy-driven access.** A directory rule evaluates group membership from the user’s department. Account creation and group membership can be checked independently.
- **Operational troubleshooting.** Start with flow run history, confirm the account and its attributes in Entra, then check the group’s membership processing status.

## Verification and next steps

The original walkthrough documents a Help Desk submission and a directory membership check. Repeat the lab with a matching department and a different department, and capture the results for both.

Before using this pattern for real onboarding, add a request approval step, source department from an approved record, and handle duplicate requests safely. Treat account recovery and offboarding as separate workflows with their own validation.

[Setup guide and validation checklist](docs/setup-guide.md) · [Related project: Entra ID to Okta SAML federation](https://github.com/dajat/iam_federation)
