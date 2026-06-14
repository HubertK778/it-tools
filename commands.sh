# 1: Introduction to Git Commits
git commit

# 2: Branching in Git
git branch bugFix
git checkout bugFix

# 3: Merging in Git 
git branch bugFix
git checkout bugFix
git commit
git checkout main
git commit
git merge bugFix

# 4: Rebase Introduction
git checkout -b bugFix
git commit
git checkout main
git commit
git checkout bugFix
git rebase main

# 1: Detach yo' HEAD
git checkout C4

# 2: Relative Refs (^)
git checkout bugFix^

# 3: Relative Refs #2 (~)
git checkout HEAD~1
git branch -f bugFix HEAD~1
git branch -f main C6

# 4: Reversing Changes in Git
git reset HEAD~1
git checkout pushed
git revert HEAD

# 1: Cherry-pick Intro
git cherry-pick C3 C4 C7

# 2: Interactive Rebase Intro
git rebase -i overHere

# 1: Grabbing Just 1 Commit
git rebase main -i
git checkout main
git cherry-pick C4

# 2: Juggling Commits
git rebase -i main
git commit --amend
git rebase -i C1
git branch -f main

# 3: Juggling Commits #2
git checkout main
git cherry-pick C2
git reset HEAD~1
git cherry-pick C2\' C3

# 4: Git Tags
git tag v0 C1
git tag v1 C2
git checkout C2

# 5: Git describe
git describe

# 1: Rebasing over 9000 times
git rebase main bugFix
git rebase bugFix side
git rebase side another
git branch -f main another

# 2: Multiple Parents
git branch bugWork C2

# 3: Branch spaghetti
git checkout one
git cherry-pick C4 C3 C2
git checkout two
git cherry-pick C5 C4 C3 C2
git branch -f three C2

# 1: Clone intro
git clone

# 2: Remote branches
git commit
git checkout o/main
git commit

# 3: Git Fetchin
git fetch

# 4: Git Pullin
git pull

# 5: Faking Teamwork
git clone
git fakeTeamwork 2
git commit
git pull

# 6: Git Pushin
git commit
git commit
git push

# 7: Diverged History
git clone
git fakeTeamwork
git commit
git pull --rebase
git push

# 8: Locked Main
git branch -f main o/main
git checkout -b feature C2
git push origin feature

# 1: Push Main
git fetch
git rebase o/main side1
git rebase side1 side2
git rebase side2 side3
git rebase side3 main
git push

# 2: Merging with remotes
git checkout main
git pull
git merge side1
git merge side2
git merge side3
git push

# 3: Remote tracking
git checkout -b side o/main
git commit
git pull --rebase
git push

# 4: Git push arguments
git push origin main
git push origin foo

# 5: Git push arguments -- Expanded
git push origin main^:foo
git push origin foo:main

# 6: Fetch arguments
git fetch origin c3:foo
git fetch origin c6:main
git checkout foo
git merge main

# 7: Source of nothing
git push origin :foo
git fetch origin :bar

# 8: Pull arguments
git pull origin c3:foo
git pull origin c2:side