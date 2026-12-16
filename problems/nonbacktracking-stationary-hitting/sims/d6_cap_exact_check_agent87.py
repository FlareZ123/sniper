from fractions import Fraction as F

C = F(8333, 96390)
M = {2: F(-19931, 48195), 4: F(-19931, 96390), 6: F(0)}

def solve(A, b):
    n = len(b)
    a = [[F(x) for x in row] + [F(b[i])] for i, row in enumerate(A)]
    for col in range(n):
        pivot = next(r for r in range(col, n) if a[r][col])
        a[col], a[pivot] = a[pivot], a[col]
        z = a[col][col]
        a[col] = [x / z for x in a[col]]
        for r in range(n):
            if r == col:
                continue
            z = a[r][col]
            if z:
                a[r] = [a[r][j] - z * a[col][j] for j in range(n + 1)]
    return [a[i][n] for i in range(n)]

def local_margin(n, edges, root=0):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    deg = [len(a) for a in adj]
    assert deg[root] in (2, 4)
    assert all(d in (2, 4, 6) for i, d in enumerate(deg) if i != root)

    S = F(0)
    for v in range(n):
        if v == root:
            continue
        U = [u for u in range(n) if u != v]
        ix = {u: i for i, u in enumerate(U)}
        A = [[F(0) for _ in U] for __ in U]
        b = [F(0) for _ in U]
        for u in U:
            i = ix[u]
            A[i][i] = deg[u]
            if u == root:
                b[i] = F(1)
            for w in adj[u]:
                if w != v:
                    A[i][ix[w]] -= 1
        x = solve(A, b)

        B = [[5 * A[i][j] for j in range(len(U))] for i in range(len(U))]
        for u in adj[v]:
            B[ix[u]][ix[u]] -= 1
        y = solve(B, [5 * z for z in b])
        dot = sum((x[ix[u]] * F(4, 5) * y[ix[u]] for u in adj[v]), F(0))
        S += dot - F(1, 6)

    sm = sum((M[deg[v]] for v in range(n) if v != root), F(0))
    mr = F(-19931, 96390) if deg[root] == 2 else F(-19931, 48195)
    return S - C * (n - 1) + sm - mr, S, deg

H62 = [
    (0,5),(0,6),
    (1,2),(1,3),(1,4),(1,5),(1,6),(1,7),
    (2,3),(2,4),(2,5),(2,6),(2,7),
    (3,4),(3,5),(3,6),(3,7),
    (4,5),(4,6),(4,7),
    (5,7),(6,7)
]
H9 = [
    (0,1),(0,2),
    (1,3),(1,4),(1,5),(1,6),(1,8),
    (2,7),
    (3,4),(3,5),(3,6),(3,7),(3,8),
    (4,5),(4,6),(4,7),(4,8),
    (5,6),(5,7),(5,8),
    (6,7),(6,8),(7,8)
]

for name, n, edges in (("H_(6,2)", 8, H62), ("n=9 best census graph", 9, H9)):
    margin, score, degrees = local_margin(n, edges)
    print(name, "degrees=", degrees, "S=", score, "margin=", margin)
