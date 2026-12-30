[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$UserPrincipalName,

    [Parameter(Mandatory = $true)]
    [string]$ExpectedDepartment,

    [Parameter(Mandatory = $true)]
    [string]$HelpDeskGroupId,

    [ValidateSet("Present", "Absent")]
    [string]$ExpectedMembership = "Present"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command Connect-MgGraph -ErrorAction SilentlyContinue)) {
    throw "Microsoft Graph PowerShell SDK is required. Install the Microsoft.Graph module first."
}

Connect-MgGraph -Scopes @("User.Read.All", "GroupMember.Read.All")

try {
    $user = Get-MgUser -UserId $UserPrincipalName -Property Id, DisplayName, UserPrincipalName, Department, AccountEnabled

    if (-not $user) {
        throw "The Entra user was not found. Check the synthetic test UPN and tenant."
    }

    $groupMembers = Get-MgGroupMember -GroupId $HelpDeskGroupId -All
    $isMember = @($groupMembers | Where-Object { $_.Id -eq $user.Id }).Count -gt 0

    $departmentMatches = $user.Department -eq $ExpectedDepartment
    $membershipState = if ($isMember) { "Present" } else { "Absent" }
    $membershipMatches = $membershipState -eq $ExpectedMembership
    $passed = $departmentMatches -and $membershipMatches

    [PSCustomObject]@{
        UserFound             = $true
        DepartmentExpected    = $ExpectedDepartment
        DepartmentObserved    = $user.Department
        DepartmentMatches     = [bool]$departmentMatches
        MembershipExpected    = $ExpectedMembership
        MembershipObserved    = $membershipState
        MembershipMatches     = [bool]$membershipMatches
        AccountEnabled        = $user.AccountEnabled
        Passed                = [bool]$passed
    } | Format-List

    if (-not $passed) {
        throw "The Entra postcondition check failed. Confirm dynamic group evaluation and inspect the flow run."
    }
}
finally {
    Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
}
