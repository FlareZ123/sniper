"""Exact standard-library checks of the four-vertex clique-product lift.

The companion manuscript proves the construction for arbitrary inputs with
the stated hypotheses.  This file tests its full integer product identity,
error increment, repeatability, and rank preservation on four distinct seeds.
"""

from fractions import Fraction
import json


def adjacency(n, edges):
    out = [[0] * n for _ in range(n)]
    for i, j in edges:
        assert i != j
        out[i][j] = out[j][i] = 1
    return out


def product(b, c):
    n = len(b)
    return [[sum(b[i][k] * c[k][j] for k in range(n))
             for j in range(n)] for i in range(n)]


def discrepancy(p):
    return [[v-int(i != j) for j, v in enumerate(row)]
            for i, row in enumerate(p)]


def rational_rank(a):
    a = [[Fraction(x) for x in row] for row in a]
    n, m, rank = len(a), len(a[0]), 0
    for j in range(m):
        pivot = next((i for i in range(rank, n) if a[i][j]), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        divisor = a[rank][j]
        a[rank] = [v/divisor for v in a[rank]]
        for i in range(rank+1, n):
            if a[i][j]:
                factor = a[i][j]
                a[i] = [v-factor*w for v, w in zip(a[i], a[rank])]
        rank += 1
        if rank == n:
            break
    return rank


def lift(b, c, u, v):
    n = len(b)
    p = product(b, c)
    assert b[u][v] == 1 and sum(b[u]) == sum(b[v]) == 2
    assert all(p[i][j] == int(i != j) for i in range(n) for j in (u, v))
    assert c[u][v] == 0
    bb = [row[:] + [0]*4 for row in b] + [[0]*(n+4) for _ in range(4)]
    cc = [row[:] + [0]*4 for row in c] + [[0]*(n+4) for _ in range(4)]
    a, q, r, d = range(n, n+4)
    bb[u][v] = bb[v][u] = 0
    for i, j in ((u,a), (a,q), (q,r), (r,d), (d,v)):
        bb[i][j] = bb[j][i] = 1
    for i in range(n):
        values = (c[v][i], 1-c[u][i], 1-c[v][i], c[u][i])
        for j, value in zip((a,q,r,d), values):
            cc[i][j] = cc[j][i] = value
    for i, j in ((a,r), (a,d), (q,d)):
        cc[i][j] = cc[j][i] = 1
    return bb, cc, u, a


def seeds():
    n = 5
    b = adjacency(n, [(i,(i+1) % n) for i in range(n)])
    c = adjacency(n, [(i,(i+2) % n) for i in range(n)])
    yield "exact_cycle", b, c, 0, 1, 0

    b = adjacency(6, [(0,2),(1,3),(0,4),(1,4),(2,5),(3,5),(4,5)])
    c = adjacency(6, [(0,3),(1,2),(0,5),(1,5),(2,4),(3,4),(4,5)])
    yield "six_vertex_rank_one", b, c, 0, 2, 1

    b = adjacency(7, [(0,1),(0,4),(0,5),(0,6),(1,2),(1,3),(1,6),(2,5),(3,4)])
    c = adjacency(7, [(0,1),(0,2),(0,3),(0,6),(1,4),(1,5),(1,6),(2,4),(3,5)])
    yield "seven_vertex_rank_two", b, c, 2, 5, 2

    b = adjacency(7, [(i,(i+1) % 5) for i in range(5)] + [(0,5),(0,6),(5,6)])
    c = adjacency(7, [(i,(i+2) % 5) for i in range(5)] +
                  [(i,j) for i in (0,1,4) for j in (5,6)])
    yield "cycle_triangle_bouquet", b, c, 2, 3, 3


def verify_seed(name, b, c, u, v, expected_rank, rounds=6):
    p = product(b,c)
    e = discrepancy(p)
    initial_n = len(b)
    initial_error = sum(x != 0 for row in e for x in row)
    h = sum(sum(row) != 2 for row in b)
    cases = []
    for iteration in range(rounds+1):
        n = len(b)
        for factor in (b,c):
            assert all(factor[i][i] == 0 for i in range(n))
            assert all(factor[i][j] in (0,1) and factor[i][j] == factor[j][i]
                       for i in range(n) for j in range(n))
        p = product(b,c)
        e = discrepancy(p)
        count = sum(x != 0 for row in e for x in row)
        assert n == initial_n+4*iteration
        assert count == initial_error+2*h*iteration
        assert rational_rank(e) == expected_rank
        assert sum(sum(row) != 2 for row in b) == h
        assert all(e[u][i] == e[i][u] == e[v][i] == e[i][v] == 0
                   for i in range(n))
        cases.append({"iteration":iteration,"n":n,"ordered_errors":count,
                      "degree_exceptions":h,"discrepancy_rank":expected_rank})
        if iteration == rounds:
            break
        old_p, old_d = p, list(map(sum,b))
        b, c, u, v = lift(b,c,u,v)
        new_p = product(b,c)
        for i in range(n+4):
            for j in range(n+4):
                if i < n and j < n:
                    expected = old_p[i][j]
                elif i < n:
                    expected = 1 if j-n in (0,3) else old_d[i]-1
                elif j < n:
                    expected = 1
                else:
                    expected = int(i != j)
                assert new_p[i][j] == expected, (name,iteration,i,j)
    return {"seed":name,"cases":cases}


if __name__ == "__main__":
    results = [verify_seed(*seed) for seed in seeds()]
    print(json.dumps({"status":"PASS","families":results},indent=2))
