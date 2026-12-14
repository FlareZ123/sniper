#!/usr/bin/env python3
"""Exact check of the sharp six-vertex uniform positive rank-one witness.

No general theorem is inferred from this finite calculation.
"""
import itertools
import json
from fractions import Fraction

N = 6
B_EDGES = [(0, 3), (0, 4), (0, 5), (1, 3), (1, 5), (2, 3), (2, 4)]
C_EDGES = [(0, 1), (0, 2), (0, 3), (1, 4), (2, 5), (3, 4), (3, 5)]
CORE = {0, 3}

def adjacency(n, edges):
    out = [[0] * n for _ in range(n)]
    assert len(set(edges)) == len(edges)
    for i, j in edges:
        assert 0 <= i < j < n
        out[i][j] = out[j][i] = 1
    return out

def main():
    b, c = adjacency(N, B_EDGES), adjacency(N, C_EDGES)
    p = [[sum(b[i][k] * c[k][j] for k in range(N))
          for j in range(N)] for i in range(N)]
    err = [[p[i][j] - int(i != j) for j in range(N)] for i in range(N)]
    assert err == [[int(i in CORE and j in CORE) for j in range(N)]
                   for i in range(N)]
    e = sum(x != 0 for row in err for x in row)
    assert e == 4 and 3 * e == 2 * N
    clean = sorted(set(range(N)) - CORE)
    assert [sum(b[i]) for i in range(N)] == [3, 2, 2, 3, 2, 2]
    assert [sum(c[i]) for i in range(N)] == [3, 2, 2, 3, 2, 2]
    for u in clean:
        assert sum(b[u][a] for a in CORE) == 1
        assert sum(c[u][a] for a in CORE) == 1
    for a in CORE:
        assert sum(b[a][j] * c[j][a] for j in range(N)) == 1
        assert sum(b[a][j] for j in CORE) == 1
        assert sum(c[a][j] for j in CORE) == 1
    print(json.dumps({
        "n": N, "core": sorted(CORE), "lambda": 1,
        "B_edges": B_EDGES, "C_edges": C_EDGES,
        "product": p, "error": err, "ordered_error_count": e,
        "conclusion": "exact uniform positive rank-one sharpness witness PASS",
        "scope": "finite witness only; analytic theorem is separate"
    }, indent=2))

if __name__ == "__main__":
    main()
