#!/usr/bin/env bash
set -e   # stop on first failure

cd /Users/rashmi/Documents/c1/ai-engineering-from-scratch
#uv venv
source .venv/bin/activate  # or .venv\Scripts\activate on Windows

#uv pip install --python .venv/bin/python numpy torch
#uv pip install --python .venv/bin/python requirements.txt

rustc --version
cargo --version

python3 phases/00-setup-and-tooling/01-dev-environment/scratch/t1.py

python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route beginner
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route ml-foundations
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route llm-engineering
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route agents
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route mcp
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route agent-skills
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route certification

#--show-later
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route beginner --show-later
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route ml-foundations --show-later
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route llm-engineering --show-later
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route agents --show-later
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route mcp --show-later
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route agent-skills --show-later
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route certification --show-later

rustc phases/00-setup-and-tooling/01-dev-environment/code/main.rs -o /tmp/aiefs-lesson-main && /tmp/aiefs-lesson-main
python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py
node phases/00-setup-and-tooling/01-dev-environment/code/verify.ts

#bash run_checks.sh
