$Path = 'C:\Mayker'
$Folder_Count = 0
# if ($_.PSIsContainer) {$Folder_Count++} => If current item in the pipeline,
# is a directory or a folder, increment the folder count
Get-ChildItem $Path | ForEach-Object -Process { if ($_.PSIsContainer) {$Folder_Count++}}
$Folder_Count
#ForEach-Object : Allows you to stay in the pipe line