# PowerShell script to rewrite all commits with correct email
Write-Host "Rewriting all commits with correct email address..."

# Configure git with correct email
git config user.email "dawit.workye-ug@aau.edu.et"
git config user.name "Dawit212119"

# Get all commit hashes
$commits = git rev-list --reverse HEAD

$commitIndex = 0
foreach ($commit in $commits) {
    $commitIndex++
    Write-Host "Processing commit $commitIndex of $($commits.Count): $commit"
    
    # Get commit details
    $message = git log --format=%B -n 1 $commit
    $date = git log --format=%ad -n 1 $commit
    
    # Create new commit with correct author
    git checkout $commit
    git commit --amend --author="Dawit212119 <dawit.workye-ug@aau.edu.et>" --date="$date" -m "$message"
    
    Write-Host "✓ Rewrote commit $commitIndex"
}

Write-Host "Finished rewriting all commits!"
Write-Host "Now force push to update remote repository..."
