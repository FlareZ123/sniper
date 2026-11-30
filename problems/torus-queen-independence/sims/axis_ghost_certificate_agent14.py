"""Exact obstruction to a single-axis residual on one coarse quotient fiber.

Run from this directory. Uses the kernel and unit-pivot elimination of
coarse_modular_certificate_agent14.py.
"""
import itertools
import numpy as np
from coarse_modular_certificate_agent14 import Model, solve, D, selected_kernels

for p, count in [(5, 27), (7, 1)]:
    n = p*p
    K = np.array(list(itertools.product(range(p), repeat=2)), dtype=np.int64)
    rows = []
    for L in [(1,0), (0,1), (1,1), (1,-1)]:
        vals = K @ np.array(L) % p
        for a in range(p):
            rows.append(np.r_[(vals == a).astype(np.int64), 0])
    e = D.index((0,0,1))
    M = Model(p, selected_kernels(p)[0])
    g = M.ge[e]
    for x in itertools.islice(itertools.product(range(n), repeat=2), count):
        a = (np.array(x) - p*K) % n
        rows.append(np.r_[g[a[:,0],a[:,1]], M.B])
    A = np.asarray(rows, dtype=np.int64) % n
    shape = A.shape
    ok, hist, phase, row = solve(A,p,2)
    print(p, shape, hist.tolist(), phase, row, flush=True)
    assert not ok
print("PASS: single-axis coarse-fiber residual impossible")
