#!/bin/bash
# Run this each day after completing a learning entry
# Usage: bash scripts/daily-push.sh "Day 6 - Attention Mechanism"

MSG=${1:-"Daily learning push"}

git add .
git commit -m "📚 learn: $MSG

Part of #AITestingJourney — Month 1 AI Fundamentals
Each entry includes: concept summary + QA test cases + domain context"
git push

echo "✅ Pushed: $MSG"
