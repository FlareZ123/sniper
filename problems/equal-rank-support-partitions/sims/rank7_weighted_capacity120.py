#!/usr/bin/env python3
"""Find small integer covers of the 103 rank-seven context masks.

Build rank7_weighted_capacity120.cpp with g++ -O3 -std=c++17 -mpopcnt.
Pass its output to this program. SciPy MILP is only a certificate
discovery engine: all returned incidences and numeric gaps are checked
exactly below, and the published Lean file checks its literal certificates
without using SciPy, this program or any native_decide.
"""
import sys
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint

def read_contexts(path):
    contexts = []
    with open(path, encoding="utf-8") as f:
        for line in f:
            p = line.split()
            if p[0] == "T":
                contexts.append((int(p[1]), []))
            elif p[0] == "H":
                contexts[-1][1].append((int(p[1]), tuple(map(int, p[2:]))))
            else:
                raise ValueError(line)
    assert len(contexts) == 103
    assert sum(t.bit_count() == 23 for t, _ in contexts) == 89
    assert sum(t.bit_count() == 27 for t, _ in contexts) == 14
    return contexts

def solve(t, planes):
    points = [x for x in range(1, 64) if t >> x & 1]
    d, k = (3, 5) if len(points) == 23 else (5, 9)
    h = np.array([[int(m >> x & 1) for x in points] for m, _ in planes])
    a = np.vstack([h.T, np.ones(len(planes))])
    con = LinearConstraint(
        a,
        lb=np.r_[np.full(len(points), d), 0],
        ub=np.r_[np.full(len(points), np.inf), k],
    )
    r = milp(np.ones(len(planes)), integrality=np.ones(len(planes)),
             bounds=Bounds(0, 1), constraints=con)
    assert r.x is not None
    ids = [i for i, v in enumerate(r.x) if round(float(v)) == 1]
    normals = [planes[i][1] for i in ids]
    assert len(normals) == k and 8*k < 15*d
    assert all(len(n) == 6 and any(n) for n in normals)
    for x in [0] + points:
        assert sum(sum(n[j] for j in range(6) if x >> j & 1) == 0
                   for n in normals) >= d
    return d, normals

if __name__ == "__main__":
    assert len(sys.argv) == 2, "usage: rank7_weighted_capacity120.py context-output.txt"
    for t, planes in read_contexts(sys.argv[1]):
        d, ns = solve(t, planes)
        cells = ", ".join("(1, ⟨" + ", ".join(map(str, n)) + "⟩)" for n in ns)
        print(f"  ⟨{t}, {d}, [{cells}]⟩,")
