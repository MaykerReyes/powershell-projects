function WinlogonEventIdToString($EventID) 
{
	switch($EventID)
	{
		7001
		{
			"Logon";
			break
		}
		7002
		{
			"Logoff";
			break
		}
	}
}

# look up SID in Active Directory and cache the results in a hastable
$AdUsers = @{}

function SidToAdUser($sid)
{
	$AdUser = $AdUsers[$sid]
    if ($null -eq $AdUser)
    {
        $AdUser = $AdUsers[$sid] = [adsi] ("LDAP://<SID=" + $sid + ">")        
    }
    return $AdUser
}

$outputFilename = [System.IO.Path]::GetTempPath() + "DisplayLatestLogonEvents1.html"

# The first select extracts the SID from the event log entry and converts the event id to a descriptive string
# The second select is responsible for looking up the user object in active directory, using the SID
# The final select picks the various attribute data from the user object, ready for display in the table
# to retrieve only recent log entries, one can use something like this in Get-EventLog: -After (Get-Date).AddDays(-14)

Get-EventLog -LogName "System" -Source "Microsoft-Windows-Winlogon" -InstanceId 7001,7002 `
| Select-Object TimeGenerated, @{n='Operation'; e={WinlogonEventIdToString $_.EventID}}, @{n='SID';e={$_.ReplacementStrings[1]}}`
| Select-Object TimeGenerated, Operation, @{n='AdUser';e={(SidToAdUser $_.SID)}} `
| Select-Object TimeGenerated, Operation, `
            @{n='Username'; e={$_.AdUser.sAMAccountName}},`
            @{n='Full name'; e={$_.AdUser.firstname + " " + $_.AdUser.lastname}},`
            @{n='Title'; e={$_.AdUser.title}}, `
            @{n='Department'; e={$_.AdUser.department}},`
            @{n='Company'; e={$_.AdUser.company}}`
| ConvertTo-Html -Head "<style>td, th { border:1px solid grey }</style>" | Out-File $outputFilename

# this will open the default web browser
Invoke-Expression $outputFilename