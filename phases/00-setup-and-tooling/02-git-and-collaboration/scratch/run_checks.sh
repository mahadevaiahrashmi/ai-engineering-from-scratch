#!/usr/bin/env bash
set -e   # stop on first failure

cd /Users/rashmi/Documents/c1/ai-engineering-from-scratch
#uv venv
source .venv/bin/activate  # or .venv\Scripts\activate on Windows

git config --global user.name "Rashmi Mahadevaiah"
git config --global user.email "mahadevaiah.rashmi@gmail.com"

git status

git clone https://github.com/mahadevaiahrashmi/ai-engineering-from-scratch.git
cd ai-engineering-from-scratch

git checkout -b my-progress
# work through lessons, commit your code
git push origin my-progress