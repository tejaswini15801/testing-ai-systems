#!/bin/bash
set -e

echo ""
echo "🤖 AI Testing Journey — GitHub Setup"
echo "======================================"
echo ""

read -p "GitHub username: " GH_USERNAME
read -p "Your full name: " GH_NAME
read -p "Your email: " GH_EMAIL
read -p "Repo name (default: ai-testing-journey): " REPO_NAME
REPO_NAME=${REPO_NAME:-ai-testing-journey}

echo ""
echo "Config: $GH_NAME | $GH_EMAIL | github.com/$GH_USERNAME/$REPO_NAME"
read -p "Press Enter to continue..."

git config --global user.name "$GH_NAME"
git config --global user.email "$GH_EMAIL"
echo "✅ Git configured"

git init
git add .
git commit -m "🚀 feat: AI Testing Journey — Month 1 Week 1

Concepts covered (all with QA test cases):
- What is an LLM? + non-determinism testing
- Tokens & Context Window + overflow boundary tests
- Temperature & Top-p + config validation strategy
- System vs User vs Assistant Prompt + 3 real system prompts
- What is RAG? + 4 concrete RAG test cases
- Week 1 Recap + AI vs traditional testing mental model"

git branch -M main
git remote add origin "https://github.com/$GH_USERNAME/$REPO_NAME.git"

echo ""
echo "✅ All set! Now:"
echo "1. Create repo at: https://github.com/new"
echo "   → Name: $REPO_NAME | Public | NO README"
echo ""
echo "2. Then run:"
echo "   git push -u origin main"
