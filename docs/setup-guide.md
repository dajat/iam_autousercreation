# Onboarding lab setup and validation

Use a test tenant with Microsoft Forms, Power Automate, and Microsoft Entra ID. Verify licensing for your test users and the permissions needed by the Entra connector. The connector requests broad directory permissions, so use a dedicated lab connection and keep existing access policies in place. [Dynamic group licensing and rules](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-membership) · [Entra connector prerequisites](https://learn.microsoft.com/en-us/connectors/azuread/)

## Configure the lab

1. In Microsoft Entra ID, create a security group named **Help Desk** with **Dynamic User** membership. Set its rule to user.department -eq "Help Desk". Use the group to observe membership in the lab and leave privileged resources unassigned.
2. Create a Microsoft Forms onboarding form for authorized lab participants. Collect the fields needed by the Entra **Create user** action, including the department. Use synthetic test data and keep passwords and other secrets out of form responses.
3. Create an automated cloud flow in Power Automate. Use **When a new response is submitted**, followed by **Get response details**, with the selected form and the trigger’s response ID.
4. Add the Microsoft Entra ID **Create user** action. Map the form fields to the required account properties. In the advanced parameters, map the selected department to **Department**. Save the flow.
5. Submit a synthetic request. Check Power Automate run history for the result of user creation. In Entra, confirm the account and department, then check the Help Desk group after membership processing completes. [Microsoft group processing guidance](https://learn.microsoft.com/en-us/entra/identity/users/groups-create-rule)

## Validation checklist

| Scenario | Expected result | Evidence |
| --- | --- | --- |
| New Help Desk hire | Account created and group membership appears after processing | Flow run result, directory record, and membership status |
| New hire in another department | Account created and Help Desk membership remains absent after processing | Directory department and membership status |
| Request submitted twice | No duplicate account is created; the second request is safely handled or clearly rejected | Record current behavior; the original flow does not document a duplicate-request guard |

The original walkthrough covers the first scenario. Record results from a fresh lab run before reporting the other scenarios as verified. See the expanded [test plan](test-plan.md) and [test evidence template](test-evidence-template.md).

## Verify the resulting Entra state

Install the Microsoft Graph PowerShell SDK:

~~~powershell
Install-Module Microsoft.Graph -Scope CurrentUser
~~~

After the flow has created the synthetic user and dynamic group processing has completed, run the read-only verifier from the repository root:

~~~powershell
./scripts/Verify-EntraOnboarding.ps1 -UserPrincipalName "synthetic-user@your-test-tenant.example" -ExpectedDepartment "Help Desk" -HelpDeskGroupId "YOUR_HELP_DESK_GROUP_OBJECT_ID" -ExpectedMembership Present
~~~

For a user in another department, provide that department and set ExpectedMembership to Absent. The script requests User.Read.All and GroupMember.Read.All delegated scopes. It checks directory postconditions only; review Power Automate run history separately.

## Troubleshoot and clean up

- If the flow fails, inspect the failed action and its connection. Check required inputs and whether that user principal name already exists before retrying.
- If the account exists and membership is pending, verify the department value and check rule processing status. Wait for group evaluation before deciding whether any further action is needed.
- After validation, turn off the lab flow, remove synthetic accounts, and retire the test form, group, and connection when they are no longer needed.

[Original tutorial and screenshots](https://github.com/dajat/iam_autousercreation/blob/9e521ca52b67f941aeb78289cddb6f207e267bc4/README.md)
