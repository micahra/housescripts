$folders = @(
    "$env:LOCALAPPDATA\Microsoft\OneAuth",
    "$env:LOCALAPPDATA\Microsoft\IdentityCache"
)

foreach ($folder in $folders) {
    if (Test-Path $folder) {
        $backup = "$folder.backup_$(Get-Date -Format 'yyyyMMddHHmmss')"
        Rename-Item -Path $folder -NewName $backup
    }
}