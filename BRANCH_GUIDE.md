# Git Branching Strategy Guide

## Overview

This project follows a Git Flow branching model to keep code organized, maintainable, and deployment-ready.

## Branch Structure

### 🌲 Main Branch (`main`)
- **Purpose**: Production-ready, stable code
- **Protection**: Only merged from `dev` branch after thorough testing
- **Usage**: 
  - Never commit directly to `main`
  - Only merge tested code from `dev`
  - Tag releases here (e.g., `v1.0.0`)

### 🔧 Development Branch (`dev`)
- **Purpose**: Integration branch for all features
- **Protection**: Merge feature branches here for integration testing
- **Usage**:
  - All feature branches merge into `dev`
  - Integration testing happens here
  - Regular development work flows through this branch

### 🌿 Feature Branches
- **Naming Convention**: `feature/[module-name]` or `feature/[feature-description]`
- **Purpose**: Isolated development for specific features/modules
- **Examples**:
  - `feature/scan-engine` - Answer sheet scanning functionality
  - `feature/pdf-export` - PDF generation and export features
  - `feature/ui-polish` - UI improvements and refinements
  - `feature/camera-permissions` - Camera permission handling
  - `feature/storage-integration` - File storage integration

## Workflow Examples

### Starting a New Feature

```bash
# 1. Switch to dev and pull latest changes
git checkout dev
git pull origin dev

# 2. Create and switch to new feature branch
git checkout -b feature/scan-engine

# 3. Make your changes and commit
git add .
git commit -m "Add scan engine module"

# 4. Push feature branch
git push origin feature/scan-engine
```

### Merging Feature to Dev

```bash
# 1. Make sure feature is complete and tested
git checkout dev
git pull origin dev

# 2. Merge feature branch
git merge feature/scan-engine

# 3. Push to dev
git push origin dev
```

### Releasing to Main

```bash
# 1. Ensure dev is stable and tested
git checkout main
git pull origin main

# 2. Merge dev into main
git merge dev

# 3. Tag the release
git tag -a v1.0.0 -m "Release version 1.0.0: Initial stable release"

# 4. Push main and tags
git push origin main
git push origin --tags
```

### Cleanup After Merge

```bash
# Delete local feature branch
git branch -d feature/scan-engine

# Delete remote feature branch (if pushed)
git push origin --delete feature/scan-engine
```

## Commit Message Guidelines

Use clear, descriptive commit messages:

```
feature: Add camera scanning functionality
fix: Resolve MainActivity package reference
refactor: Clean up export service code
docs: Update README with setup instructions
```

## Quick Reference Commands

```bash
# List all branches
git branch -a

# Create new feature branch
git checkout -b feature/[name]

# Switch branches
git checkout [branch-name]

# View branch differences
git diff dev..feature/[name]

# Update branch from dev
git checkout feature/[name]
git merge dev
```

## Best Practices

1. ✅ Always create feature branches from `dev`
2. ✅ Keep feature branches focused on one feature/module
3. ✅ Commit often with clear messages
4. ✅ Test before merging to `dev`
5. ✅ Only merge tested code from `dev` to `main`
6. ✅ Delete feature branches after merging
7. ✅ Tag releases in `main` branch

## Current Modules

Tracked feature modules:
- `scan-engine` - OMR scanning and processing
- `pdf-export` - PDF generation and sharing
- `ui-polish` - User interface improvements

