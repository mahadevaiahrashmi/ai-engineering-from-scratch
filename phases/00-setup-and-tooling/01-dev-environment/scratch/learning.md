The main learning is that **creating or activating a virtual environment does not automatically install the packages your project needs**.

### What happened

The script:

```bash
source .venv/bin/activate
python3 phases/.../scratch/t1.py
```

`source` activated `.venv`, so `python3` was expected to use:

```text
/Users/rashmi/Documents/c1/ai-engineering-from-scratch/.venv/bin/python3
```

That Python was a virtual environment Python, but `.venv` was incomplete:

```text
.venv/lib/python3.13/site-packages
```

contained no NumPy or PyTorch packages.

Therefore:

```python
import numpy as np
```

failed with:

```text
ModuleNotFoundError: No module named 'numpy'
```

The virtual environment was active, but the required package was not installed inside it.

### Important distinction

A virtual environment gives you an isolated Python environment.

It does **not** mean:

- packages are automatically installed
- activation installs dependencies
- a package installed elsewhere becomes available
- the environment is complete just because it has a Python executable

The environment had Python, but not the packages needed by the script.

### Why the environment looked unusual

The `.venv` Python executable was a symlink to:

```text
/Users/rashmi/anaconda3/bin/python
```

However, the virtual environment configuration said:

```text
include-system-site-packages = false
```

That means it should not automatically see packages from the base Anaconda environment.

So even if NumPy or PyTorch existed in the base Anaconda installation, they were intentionally unavailable inside `.venv`.

The virtual environment also had no `pip` module:

```text
.venv/bin/python -m pip
No module named pip
```

But `uv` could manage packages directly:

```bash
uv pip install --python .venv/bin/python numpy torch
```

This installed NumPy and PyTorch into the virtual environment without requiring `pip` to be installed there.

### Why `set -e` mattered

The script begins with:

```bash
set -e
```

This means:

> Stop executing the script immediately when any command fails.

Because `t1.py` failed on `import numpy`, the script stopped before running the route verification commands.

This is useful because it prevents later checks from running after an essential setup step failed.

### What the script checks

The script performs three kinds of checks:

1. Tool availability
   - Rust compiler
   - Cargo

2. Python smoke test
   - NumPy import
   - NumPy vector calculation
   - PyTorch import
   - CUDA/MPS accelerator detection
   - MPS tensor allocation

3. Route-specific environment checks
   - Beginner
   - ML foundations
   - LLM engineering
   - Agents
   - MCP
   - Agent Skills
   - Certification

The first failure occurred in the Python smoke test, so all later route checks were skipped by `set -e`.

### What was learned about environment troubleshooting

A good troubleshooting sequence is:

1. Confirm the script is running the expected Python.
2. Confirm the virtual environment is active.
3. Confirm the virtual environment’s Python executable.
4. Check whether the required package is importable.
5. Check whether `pip` is available.
6. Install packages into the active virtual environment.
7. Rerun the exact failing command.
8. Rerun the complete script.

The exact failing command was:

```bash
python3 .../scratch/t1.py
```

The exact cause was:

```text
numpy was missing from .venv
```

The fix was:

```bash
uv pip install --python .venv/bin/python numpy torch
```

### The broader lesson

Virtual environments isolate dependencies, but they do not provide dependencies.

For every project:

```text
create environment
→ activate environment
→ install project dependencies
→ run project
```

Activation only selects the environment. Installation populates it.

In this case, `.venv` had been created but its dependencies had not been installed.