# Run once after closing Cursor on Puzzle_1 — moves last desktop project folder.
$src = "C:\Users\enter\OneDrive\Desktop\Puzzle_1"
$dest = "C:\Users\enter\OneDrive\Projects\Puzzle_1"
if (-not (Test-Path $src)) {
    Write-Host "Puzzle_1 already moved or missing."
    exit 0
}
if (Test-Path $dest) {
    Write-Error "Destination already exists: $dest"
    exit 1
}
Move-Item $src $dest
$shell = New-Object -ComObject WScript.Shell
$lnk = Join-Path ([Environment]::GetFolderPath("Desktop")) "Chloe Puzzle.lnk"
if (Test-Path $lnk) {
    $s = $shell.CreateShortcut($lnk)
    $s.TargetPath = Join-Path $dest "index.html"
    $s.WorkingDirectory = $dest
    $s.Save()
}
Write-Host "Moved Puzzle_1 to Projects and fixed Chloe Puzzle shortcut."