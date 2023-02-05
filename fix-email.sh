#!/bin/bash
# Script to fix author email for all commits

# Create a new branch to work on
git checkout -b fix-author-email

# Use git rebase to change author email for all commits
git rebase -i --exec ' \
    if [ "$GIT_AUTHOR_EMAIL" = "dawit212119@example.com" ]; then \
        export GIT_AUTHOR_EMAIL="dawit212119@gmail.com"; \
        export GIT_COMMITTER_EMAIL="dawit212119@gmail.com"; \
    fi; \
    git commit --amend --no-edit --reset-author-date' HEAD~111
