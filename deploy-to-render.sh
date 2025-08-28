#!/bin/bash

# EventCraft Render Deployment Script
echo "🚀 Starting EventCraft deployment to Render..."

# Check if git is clean
if [ -n "$(git status --porcelain)" ]; then
    echo "❌ Git working directory is not clean. Please commit all changes first."
    exit 1
fi

# Check if we're on main/master branch
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "main" ] && [ "$CURRENT_BRANCH" != "master" ]; then
    echo "⚠️  Warning: You're not on main/master branch. Current branch: $CURRENT_BRANCH"
    read -p "Continue anyway? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Push to remote
echo "📤 Pushing to remote repository..."
git push origin $CURRENT_BRANCH

if [ $? -eq 0 ]; then
    echo "✅ Code pushed successfully!"
    echo ""
    echo "🎯 Next steps:"
    echo "1. Go to https://dashboard.render.com"
    echo "2. Create new Blueprint Instance"
    echo "3. Connect your Git repository"
    echo "4. Render will auto-detect render.yaml"
    echo "5. Click 'Create New Blueprint Instance'"
    echo ""
    echo "🔍 Monitor deployment at: https://dashboard.render.com"
    echo "📊 Check logs for any errors"
    echo ""
    echo "✅ Deployment initiated! Render will handle the rest automatically."
else
    echo "❌ Failed to push code. Please check your git configuration."
    exit 1
fi
