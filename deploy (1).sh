#!/bin/bash
# ══════════════════════════════════════════════════════════════
# VON App — Deploy Script
# Run this on YOUR computer to build and push to GitHub
# Render will then auto-deploy from GitHub
# ══════════════════════════════════════════════════════════════

set -e  # Stop on any error

echo ""
echo "🛴 VON — Build & Deploy Script"
echo "================================"

# Step 1: Check Flutter is installed
echo ""
echo "1️⃣  Checking Flutter..."
flutter --version || { echo "❌ Flutter not found. Install from https://flutter.dev"; exit 1; }

# Step 2: Enable web support
echo ""
echo "2️⃣  Enabling Flutter web..."
flutter config --enable-web

# Step 3: Get dependencies
echo ""
echo "3️⃣  Getting packages..."
flutter pub get

# Step 4: Build Flutter web
echo ""
echo "4️⃣  Building Flutter web (this takes 2-3 minutes)..."
flutter build web \
  --release \
  --web-renderer html \
  --no-tree-shake-icons

echo "✅ Flutter web built successfully!"
echo "   Output: build/web/"

# Step 5: Verify build output exists
if [ ! -f "build/web/index.html" ]; then
  echo "❌ Build failed — build/web/index.html not found"
  exit 1
fi

echo ""
echo "5️⃣  Staging files for Git..."
git add build/web/ -f     # -f forces add even if build/ was in .gitignore
git add Dockerfile nginx.conf .dockerignore .gitignore pubspec.yaml
git add lib/main.dart
git add web/index.html 2>/dev/null || true

# Step 6: Commit
echo ""
echo "6️⃣  Committing..."
git commit -m "Deploy: Flutter web build $(date '+%Y-%m-%d %H:%M')"

# Step 7: Push to GitHub
echo ""
echo "7️⃣  Pushing to GitHub..."
git push origin main

echo ""
echo "🎉 DONE! Render will now auto-deploy."
echo "   Watch your build at: https://dashboard.render.com"
echo "   Build should succeed in ~2 minutes."
echo ""
