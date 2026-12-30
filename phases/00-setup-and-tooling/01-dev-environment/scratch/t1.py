import sys
print(f"Python {sys.version}")

import numpy as np
print(f"NumPy {np.__version__}")
a = np.array([1, 2, 3])
print(f"Vector: {a}, dot product with itself: {np.dot(a, a)}")

import torch

print(f"CUDA available: {torch.cuda.is_available()}")
print(f"MPS available:  {torch.backends.mps.is_available()}")

if torch.cuda.is_available():
    print(f"GPU: {torch.cuda.get_device_name(0)}")
# Metal Performance Shaders
# MPS has no get_device_name — just confirm the device is usable
if torch.backends.mps.is_available():
    device = torch.device("mps")
    print(f"Using device: {device}")
    x = torch.randn(3, 3, device=device)   # smoke test: actually allocates on the GPU
    print(f"Test tensor on MPS: {x.device}")

print("hello world")

#python3 t1.py