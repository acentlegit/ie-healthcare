#!/bin/bash

# ================================
# CONFIGURATION
# ================================
REPO_URL="https://github.com/acentlegit/ie-healthcare.git"
BRANCH="main"
COMMIT_MESSAGE="Initial commit: Intent-Based Healthcare Platform"

# ================================
# SAFETY CHECKS
# ================================
if ! command -v git &> /dev/null
then
  echo "❌ Git is not installed. Please install Git first."
  exit 1
fi

if [ ! -f "README.md" ]; then
  echo "❌ README.md not found. Run this script from the root of the project."
  exit 1
fi

# ================================
# INITIALIZE GIT
# ================================
echo "🔧 Initializing Git repository..."
git init

# ================================
# SET BRANCH
# ================================
git branch -M $BRANCH

# ================================
# ADD REMOTE
# ================================
echo "🔗 Adding remote repository..."
git remote remove origin 2>/dev/null
git remote add origin $REPO_URL

# ================================
# ADD FILES
# ================================
echo "📦 Adding all files..."
git add .

# ================================
# COMMIT
# ================================
echo "📝 Creating initial commit..."
git commit -m "$COMMIT_MESSAGE"

# ================================
# PUSH TO GITHUB
# ================================
echo "🚀 Pushing to GitHub..."
git push -u origin $BRANCH

# ================================
# DONE
# ================================
echo "✅ Upload complete!"
echo "🔗 Repository: $REPO_URL"

