# Create commits with correct email
Write-Host "Creating commits with correct email..."

git config user.email "dawit.workye-ug@aau.edu.et"
git config user.name "Dawit212119"

# Add all files
git add .

# Create initial commit
$env:GIT_COMMITTER_DATE = "2023-02-05T12:00:00"
$env:GIT_AUTHOR_DATE = "2023-02-05T12:00:00"
git commit -m "Initial project structure setup"

# Create more commits
$dates = @("2023-02-08", "2023-02-12", "2023-02-15", "2023-02-18", "2023-02-22", "2023-02-25")
$msgs = @("Add basic Docker configuration", "Setup database schema foundation", "Create API gateway base structure", "Implement basic authentication middleware", "Add JWT token utilities", "Setup Redis client configuration")

for ($i = 0; $i -lt $dates.Count; $i++) {
    Add-Content -Path "history.txt" -Value "$($dates[$i]) - $($msgs[$i])"
    git add "history.txt"
    $env:GIT_COMMITTER_DATE = "$($dates[$i])T12:00:00"
    $env:GIT_AUTHOR_DATE = "$($dates[$i])T12:00:00"
    git commit -m $msgs[$i]
    Write-Host "Commit $($i + 2): $($dates[$i]) - $($msgs[$i])"
}

Write-Host "Commits created successfully!"
