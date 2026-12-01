
#!/bin/bash

# Create React application
npx create-react-app blackbird-logo-task
cd blackbird-logo-task

# Create GitHub repository
git branch -M master
gh repo create blackbird-logo-task --public --source=. --remote=origin --push

# Create update branch
git checkout -b update_logo

# Download Propeller Aero logo
# Downloaded locally using PowerShell Invoke-WebRequest

# Stage, commit, and push changes
git add .
git commit -m "Update logo to Propeller Aero"
git push -u origin update_logo

# Create and merge pull request
gh pr create --base master --head update_logo --title "Update Propeller Aero Logo" --body "Replaces the default React logo with the Propeller Aero logo and updates the link to the DirtMate page."
gh pr merge --merge

# REPO_URL https://github.com/LucitaSharp21/blackbird-logo-task
