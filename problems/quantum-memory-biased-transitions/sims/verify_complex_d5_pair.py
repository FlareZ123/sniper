"""Numerically reproduce the exact C^5 rank-two cross-isoclinic pair.

The proof is in ../im-results/complex-d5-cross-isoclinic-tight-pair-agent52.md.
This script is a floating-point consistency check, not a substitute for that proof.
Requires NumPy.
"""
from math import atan, cos, sin, sqrt
import numpy as np

T0 = np.array([[1.0, 0.0], [-0.5, sqrt(3) / 2], [-0.5, -sqrt(3) / 2]])
G = [np.diag(s) for s in ((1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1))]
C = np.array([[0.0, 0.0, 1.0], [1.0, 0.0, 0.0], [0.0, 1.0, 0.0]])
R = np.array([[-0.5, -sqrt(3) / 2], [sqrt(3) / 2, -0.5]])
I2, I5 = np.eye(2), np.eye(5)

# Four tight projections Q_i.
F = [sqrt(2 / 5) * np.vstack((I2, Gi @ T0)) for Gi in G]
Q = [Fi @ Fi.conj().T for Fi in F]

# Explicit common neighbor X0.
t = 4 * sqrt(3) + sqrt(55)
theta = atan(t)
c, s = cos(theta), sin(theta)
z = (14 - 16 * c * c) / 15
v1 = np.array([2 * c / sqrt(5), 2 * s / sqrt(5), 0, 1j / sqrt(5), 0])
v2 = np.array([0, 0, sqrt(z), 0, 1j * sqrt(1 - z)])
V = np.column_stack((v1, v2))
X0 = V @ V.conj().T

# Twelve lifted A4 elements and the orbit of X0.
H = []
for i in range(4):
    for k in range(3):
        H.append(np.block([[np.linalg.matrix_power(R, k), np.zeros((2, 3))],
                           [np.zeros((3, 2)), G[i] @ np.linalg.matrix_power(C, k)]]))
X_all = [h @ X0 @ h.conj().T for h in H]
X = []
for p in X_all:
    if not any(np.linalg.norm(p - q) < 1e-9 for q in X):
        X.append(p)

err = max(np.linalg.norm(T0.T @ T0 - 1.5 * I2),
          np.linalg.norm(sum(Q) / 4 - 0.4 * I5),
          np.linalg.norm(V.conj().T @ V - I2),
          np.linalg.norm(sum(X_all) / 12 - 0.4 * I5))
for p in X:
    err = max(err, np.linalg.norm(p @ p - p), abs(np.trace(p) - 2))
    for q in Q:
        err = max(err, np.linalg.norm(p @ q @ p - 0.4 * p))
        err = max(err, np.linalg.norm(q @ p @ q - 0.4 * q))
print(f"z={z:.16g}; orbit_support={len(X)}; max_residual={err:.3e}")
assert 0 < z < 1
assert len(X) == 6
assert err < 1e-10
