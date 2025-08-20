# Prompt the user to enter a string
$string = "|||Enter |a s|tring"

# Remove single and double quotes from the string using regex
$cleanString = $string -replace '["'']', ''

# Count the number of pipe characters in the cleaned string
$pipeCount = ($cleanString -split '\|').Count - 1

# Output the original string
Write-Output "Original string: $string"

# Output the string after removing quotes
Write-Output "String after removing quotes: $cleanString"

# Output the number of pipe characters
Write-Output "Number of pipes: $pipeCount"
