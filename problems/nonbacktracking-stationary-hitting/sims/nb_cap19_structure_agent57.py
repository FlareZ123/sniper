"""Seven exact order-19 cap templates with three distinct low cuts.

This checks a derived classification; it is not a census of order-19 graphs.
Root is 18, A=0..8, B=9..17, and the exchanged vertex v is 0.
"""
from fractions import Fraction as F
from itertools import combinations
import json

C = F(1156379, 17539800)
M = F(-4172173, 26309700)


def build(name):
    # Missing edges are specified in the local 0..8 coordinates of each shore.
    if name == "42-k2":
        ma = [(0, 1), (0, 2)]
        mb = [(0, 1)]
        cross = [(0, 9), (0, 10)]
        root = [1, 2]
    elif name == "62-k4-disjoint":
        ma = [(0, 1), (0, 2), (3, 4)]
        mb = [(0, 1)]
        cross = [(0, 9), (0, 10)]
        root = [1, 2, 3, 4]
    elif name == "62-k4-star":
        ma = [(0, 1), (0, 2), (0, 3)]
        mb = [(0, 1)]
        cross = [(0, 9), (0, 10)]
        root = [0, 1, 2, 3]
    else:
        kind, kd, shape = name.split("-")
        assert kind == "64" and kd in ("k2", "k4")
        ma = [(0, 1), (0, 2), (0, 3)]
        if shape == "matching":
            mb = [(0, 1), (2, 3)]
            cross = [(0, 9), (0, 10), (0, 11)]
            rem = 12
        else:
            assert shape == "path"
            mb = [(0, 1), (0, 2)]
            cross = [(0, 9), (0, 10), (0, 11)]
            rem = 9
        if kd == "k4":
            root = [1, 2, 3, rem]
        else:
            cross += [(1, rem)]
            root = [2, 3]
    ea = [e for e in combinations(range(9), 2) if e not in ma]
    eb = [(i+9, j+9) for i, j in combinations(range(9), 2)
          if (i, j) not in mb]
    edges = sorted(ea + eb + cross + [(u, 18) for u in root])
    assert len(edges) == len(set(edges))
    deg = [0] * 19
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
    assert deg[:-1] == [8] * 18
    assert deg[18] in (2, 4)
    return deg[18], edges


def inverse(a):
    n = len(a)
    b = [[F(x) for x in row] + [F(i == j) for j in range(n)]
         for i, row in enumerate(a)]
    for i in range(n):
        p = next(j for j in range(i, n) if b[j][i])
        b[i], b[p] = b[p], b[i]
        z = b[i][i]
        b[i] = [x/z for x in b[i]]
        for j in range(n):
            if j != i:
                z = b[j][i]
                b[j] = [x-z*y for x, y in zip(b[j], b[i])]
    assert all(b[i][j] == (i == j) for i in range(n) for j in range(n))
    return [row[n:] for row in b]


def j0(edges):
    # Exact grounded Green matrix, root 18.
    lap = [[0] * 18 for _ in range(18)]
    for u, v in edges:
        if u != 18:
            lap[u][u] += 1
        if v != 18:
            lap[v][v] += 1
        if u != 18 and v != 18:
            lap[u][v] -= 1
            lap[v][u] -= 1
    inv = inverse(lap)
    assert all(sum(lap[i][h]*inv[h][j] for h in range(18)) == (i == j)
               for i in range(18) for j in range(18))
    p = [row + [F(0)] for row in inv] + [[F(0)] * 19]
    return sum((p[u][u]-p[v][u])**2 + (p[v][v]-p[u][v])**2
               for u, v in edges)


def boundary(edges, shore):
    return sum((u in shore) != (v in shore) for u, v in edges)


def main():
    names = ["42-k2", "62-k4-disjoint", "62-k4-star",
             "64-k4-matching", "64-k4-path",
             "64-k2-matching", "64-k2-path"]
    out = []
    for name in names:
        k, edges = build(name)
        cuts = [boundary(edges, set(range(9))),
                boundary(edges, set(range(9, 18))),
                boundary(edges, set(range(1, 9)) | {18})]
        assert all(x in (2, 4, 6) for x in cuts)
        value = j0(edges)
        target = 18 * (F(1, 8)+C) + (k//2)*M
        margin = target-value
        assert margin > 0, (name, value, target)
        out.append(dict(name=name, k=k, cuts=cuts, j0=str(value),
                        target=str(target), margin=str(margin)))
    print(json.dumps(out, indent=2))
    print("PASS: seven derived three-cut templates, exact positive J0 margins")


if __name__ == "__main__":
    main()
