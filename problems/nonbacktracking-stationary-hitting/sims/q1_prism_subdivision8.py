"""Direct killed-arc conditional return checks for the A8 prism family.

Run: python3 q1_prism_subdivision8.py
Only the Python standard library is needed.
"""
from fractions import Fraction as F
from itertools import product


def graph(t):
    assert t >= 1
    V = [(v, a) for v in range(6) for a in range(t)]
    adj = {v: set() for v in V}

    def add(x, y):
        assert x != y and y not in adj[x]
        adj[x].add(y)
        adj[y].add(x)

    for u in range(6):
        for v in range(u + 1, 6):
            if u // 3 != v // 3 and u % 3 != v % 3:
                continue
            for a, b in product(range(t), repeat=2):
                x, y = (u, a), (v, b)
                if u // 3 == v // 3:
                    z = ("sub", u, v, a, b)
                    adj[z] = set()
                    add(x, z)
                    add(z, y)
                else:
                    add(x, y)
    return adj


def solve(rows, rhs):
    """Exact sparse Gaussian elimination, using no floating-point data."""
    n = len(rows)
    A = [dict(row) for row in rows]
    b = [F(x) for x in rhs]
    for k in range(n):
        p = next(i for i in range(k, n) if A[i].get(k, 0))
        A[k], A[p] = A[p], A[k]
        b[k], b[p] = b[p], b[k]
        pivot = A[k][k]
        for i in range(k + 1, n):
            if not A[i].get(k, 0):
                continue
            c = A[i].pop(k) / pivot
            for j, v in A[k].items():
                if j <= k:
                    continue
                z = A[i].get(j, 0) - c * v
                if z:
                    A[i][j] = z
                else:
                    A[i].pop(j, None)
            b[i] -= c * b[k]
    x = [F(0)] * n
    for i in range(n - 1, -1, -1):
        x[i] = (b[i] - sum(v * x[j] for j, v in A[i].items() if j > i)) / A[i][i]
    assert all(sum(v*x[j] for j, v in row.items()) == F(y)
               for row, y in zip(rows, rhs))
    return x


def returns(adj, target):
    arcs = [(x, y) for x in adj for y in sorted(adj[x], key=repr) if y != target]
    ix = {e: k for k, e in enumerate(arcs)}
    rows = []
    for k, (x, y) in enumerate(arcs):
        row = {k: F(1)}
        for z in sorted(adj[y], key=repr):
            if z != x and z != target:
                j = ix[y, z]
                row[j] = row.get(j, 0) - F(1, len(adj[y]) - 1)
        rows.append(row)
    h = solve(rows, [1] * len(rows))
    return [1 + h[ix[target, y]] for y in sorted(adj[target], key=repr)]


def check(t):
    adj = graph(t)
    m = sum(map(len, adj.values())) // 2
    assert len(adj) == 6*t + 6*t*t and m == 15*t*t
    assert sorted(set(map(len, adj.values()))) == [2, 3*t]
    # The layer/coordinate symmetries and independent clone permutations
    # are transitive separately on branch and subdivision vertices.
    reps = [(0, 0), ("sub", 0, 1, 0, 0)]
    for v in reps:
        h = returns(adj, v)
        assert h == [F(2*m, len(adj[v]))] * len(adj[v]), (t, v, h)
    print(f"t={t}: n={len(adj)}, m={m}, exact conditional returns "
          f"{2*m//(3*t)} and {m}; PASS")


if __name__ == "__main__":
    for t in range(1, 5):
        check(t)
