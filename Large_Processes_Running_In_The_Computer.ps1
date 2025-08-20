$Large_Process = Get-Process | Where-Object {$_.WorkingSet64 -gt 50MB} | Sort-Object CPU -Descending
$Large_Process

# Same as the code below, I found the one below more readable.

$Large_Processes_2 = @()
$processes = Get-Process
foreach ($process in $processes)
{
    if ($process.WorkingSet64 -gt 50MB)
    {
        $Large_Processes_2 += $process
    }
}

$Large_Processes_2 | Sort-Object CPU -Descending