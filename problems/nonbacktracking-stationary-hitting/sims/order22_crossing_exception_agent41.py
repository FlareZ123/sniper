"""Exact order-22 obstruction to the order-21 preferred-cut uncrossing.

Finite structural regression only: atom-cardinality exceptions for n=20,21,22,
plus an explicit genuine degree-eight cap realizing the n=22 exception and
its exact rational J0 score.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

ROOT_DEGREES = (2, 4, 6)
CUTS = (2, 4, 6)

def f(k, s, has_root):
    t = int(has_root)
    return s * (9 - s) - (8 - k) * t + 2 * t * max(0, s - 1 - k)

def atom_exceptions(n):
    out = []
    for k, K in product(ROOT_DEGREES, CUTS):
        for a in range(9, n // 2 + 1):
            for c in range(9, n // 2 + 1):
                for i in range(1, min(a, c)):
                    atoms = (i, a-i, c-i, n+i-a-c)
                    if min(atoms) <= 0:
                        continue
                    for root_atom in range(4):
                        lower = []
                        for j, s in enumerate(atoms):
                            has_root = j == root_atom
                            m = min(s, n-s)
                            z = max(0, f(k, s, has_root), f(k, n-s, not has_root))
                            if m >= 2:
                                z = max(z, K + (2 if m < a else 0))
                            lower.append(z)
                        if lower[0] + lower[3] <= K + 6 and lower[1] + lower[2] <= K + 6:
                            out.append((k, K, a, c, i, root_atom, atoms, tuple(lower)))
    return out

def build_graph():
    # X=0..8, root=9, y=10, Z=11..21.
    n, root, y = 22, 9, 10
    X, Z = tuple(range(9)), tuple(range(11, 22))
    edges = set()
    missing_X = {(0, 1), (2, 3), (4, 5)}
    for u, v in combinations(X, 2):
        if (u, v) not in missing_X:
            edges.add((u, v))
    for u in (0, 1):
        edges.add((u, root))
    for u in (2, 3, 4, 5):
        edges.add((u, y))
    missing_Z = {
        (0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 10), (3, 10),
        (4, 5), (4, 6), (5, 6), (7, 8), (7, 9), (8, 9),
    }
    for i, j in combinations(range(11), 2):
        if (i, j) not in missing_Z:
            edges.add((11+i, 11+j))
    for i in range(4):
        edges.add((y, 11+i))
    degrees, adj = [0]*n, [0]*n
    for u, v in edges:
        degrees[u] += 1
        degrees[v] += 1
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    assert degrees == [8]*9 + [2, 8] + [8]*11
    return n, root, y, X, Z, edges, adj

def cut_size(adj, vertices):
    mask = sum(1 << v for v in vertices)
    return sum((adj[v] & ~mask).bit_count() for v in vertices)

def exact_inverse(matrix):
    n = len(matrix)
    a = [[F(x) for x in row] + [F(i == j) for j in range(n)] for i, row in enumerate(matrix)]
    for j in range(n):
        pivot = next(i for i in range(j, n) if a[i][j])
        a[j], a[pivot] = a[pivot], a[j]
        q = a[j][j]
        a[j] = [x/q for x in a[j]]
        for i in range(n):
            if i != j and a[i][j]:
                q = a[i][j]
                a[i] = [x-q*y for x, y in zip(a[i], a[j])]
    inv = [row[n:] for row in a]
    assert all(sum(matrix[i][j]*inv[j][h] for j in range(n)) == int(i == h)
               for i in range(n) for h in range(n))
    return inv

def score_j0(n, root, edges):
    vertices = [v for v in range(n) if v != root]
    ix, m = {v:i for i,v in enumerate(vertices)}, n-1
    L, arcs = [[0]*m for _ in range(m)], []
    for u, v in edges:
        if u != root:
            L[ix[u]][ix[u]] += 1
            arcs.append((ix[u], ix[v] if v != root else m))
        if v != root:
            L[ix[v]][ix[v]] += 1
            arcs.append((ix[v], ix[u] if u != root else m))
        if u != root and v != root:
            L[ix[u]][ix[v]] -= 1
            L[ix[v]][ix[u]] -= 1
    G = exact_inverse(L)
    G.append([F(0)]*m)
    return sum((G[u][u]-G[v][u])**2 for u,v in arcs)

def main():
    ex20, ex21, ex22 = (atom_exceptions(n) for n in (20, 21, 22))
    assert len(ex20) == 0 and len(ex21) == len(ex22) == 2
    expected = {(2, 4, 10, 10, 9, 1), (2, 4, 10, 10, 9, 2)}
    for n, ex in ((21, ex21), (22, ex22)):
        assert {(r[0],r[1],r[2],r[3],r[4],r[5]) for r in ex} == expected
        assert all(r[6] == (9,1,1,n-11) for r in ex)
    n, root, y, X, Z, edges, adj = build_graph()
    A, B, replacement = tuple(X)+(root,), tuple(X)+(y,), tuple(Z)
    assert (len(A),len(B),len(replacement)) == (10,10,11)
    assert (cut_size(adj,A),cut_size(adj,B),cut_size(adj,replacement)) == (4,6,4)
    assert len(set(A)&set(B)) == 9
    cuts = []
    for s in range(2,n//2+1):
        for S in combinations(range(n),s):
            c = cut_size(adj,S)
            if c <= 6:
                cuts.append((c,s,S))
    hist = Counter((c,s) for c,s,_ in cuts)
    assert hist == Counter({(4,10):1,(4,11):2,(6,9):1,(6,10):1})
    assert sum(1 for c,s,S in cuts if c==4 and s==10 and set(S)==set(A)) == 1
    assert sum(1 for c,s,_ in cuts if c==4 and s==10) == 1
    J0 = score_j0(n,root,edges)
    target = 21*F(1674427,8769900)-F(4172173,26309700)
    margin = target-J0
    assert J0 == F(4230438779,1225125000)
    assert margin == F(14248979163493,35814079125000) > 0
    print("ATOM_EXCEPTIONS n20=0 n21=2 n22=2")
    print("ORDER22_CUT_HISTOGRAM",dict(sorted(hist.items())))
    print("CROSSED_MINCUT A=10|12/4, B=10|12/6, replacement Z=11|11/4")
    print("J0",J0,"TARGET",target,"MARGIN",margin)
    print("PASS")

if __name__ == "__main__":
    main()
