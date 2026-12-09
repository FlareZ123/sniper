#!/usr/bin/env python3
"""Exact combinatorial diagnostics for constant-width limited cycle constructions.
No external libraries. The analytic proof handles all lengths; this replay checks
literal W1/W2'/W3, dependency digraph, and sound coefficient-identity closure.
"""
from itertools import combinations
from collections import Counter


def construct(k):
    assert k >= 3
    if k == 3:
        n, b, p, t = 4, [1, 2, 3], 3, 1
    elif k == 4:
        n, b, p, t = 5, [1, 2, 3, 4], 3, 4
    elif k == 5:
        n, b, p, t = 5, [1, 2, 1, 3, 4], 3, 4
    else:
        n, p, t = 5, 4, 3
        base = {0: [1, 2, 3, 1, 2, 3],
                1: [1, 2, 3, 1, 2, 4, 3],
                2: [1, 2, 3, 4, 1, 2, 4, 3]}[k % 3]
        b = [1, 2, 3] * ((k - len(base)) // 3) + base
    assert len(b) == k
    # Special rows 0..k-1, D=k, then one singleton pair row per column pair.
    D = k
    E1 = {(0, p), (D, t)} | {(i, b[(i+1) % k]) for i in range(1, k)}
    E2 = [((i, 0), ((i+1) % k, b[(i+1) % k])) for i in range(k)]
    E2.append(((0, b[1]), (D, 0 if k == 3 else b[1])))
    for r, (a, c) in enumerate(combinations(range(n), 2), k+1):
        E1.update(((r, a), (r, c)))
    m = k+1+n*(n-1)//2
    return m, n, E1, E2


def check(k):
    m, n, E1, E2 = construct(k)
    cells = list(E1) + [z for e in E2 for z in e]
    H = set(cells)
    assert len(cells) == len(H)
    assert all(0 <= r < m and 0 <= c < n for r,c in cells)
    rows = [{c for r,c in E1 if r == i} for i in range(m)]
    count = Counter(pair for cs in rows for pair in combinations(sorted(cs),2))
    assert all(v == 1 for v in count.values()) and len(count) == n*(n-1)//2
    assert all(1 <= len(cs) <= 2 for cs in rows)
    assert len(E1) == m + n*(n-1)//2
    owner = {z:i for i,e in enumerate(E2) for z in e}
    nondeg = {i for i,((r,c),(s,d)) in enumerate(E2) if r != s and c != d}
    cross = lambda e: ((e[0][0],e[1][1]), (e[1][0],e[0][1]))
    arcs = set()
    for i in nondeg:
        x,y = cross(E2[i])
        assert not (x in E1 and y in E1)
        if x in H and y in H:
            for z in (x,y):
                j = owner.get(z,-1)
                if j in nondeg and j != i:
                    arcs.add((i,j))
            assert not (x in owner and y in owner and owner[x] == owner[y])
    expected = {(i,(i+1)%k) for i in range(k)}
    if k == 3:
        expected.add((0,k))
    assert arcs == expected
    # W3: all cross-cells between disjoint row and column vertex sets.
    edges = [((z,), False) for z in E1] + [(e,True) for e in E2]
    w3checks = 0
    for (e,pe),(f,pf) in combinations(edges,2):
        if not (pe or pf): continue
        er,ec = {r for r,c in e},{c for r,c in e}
        fr,fc = {r for r,c in f},{c for r,c in f}
        if er & fr or ec & fc: continue
        crossed = {(r,c) for r in er for c in fc} | {(r,c) for r in fr for c in ec}
        assert crossed - H, (k,e,f)
        w3checks += 1
    # Sound equality closure: different owner vectors with shared row/col or
    # a vacant opposite cell have zero dot. A resolved owner's other half may
    # be substituted. No circular inference is accepted.
    resolved = set(range(len(E2))) - nondeg
    resolved |= {i for i in nondeg if any(z not in H for z in cross(E2[i]))}
    def reps(z):
        i = owner.get(z,-1)
        return E2[i] if i in resolved else (z,)
    def orth(x,y):
        if x == y or (x in owner and y in owner and owner[x] == owner[y]):
            return False
        (r,c),(s,d) = x,y
        return r == s or c == d or (r,d) not in H or (s,c) not in H
    order=[]
    while True:
        new=[]
        for i in sorted(nondeg-resolved):
            x,y = cross(E2[i])
            if any(orth(u,v) for u in reps(x) for v in reps(y)):
                new.append(i)
        if not new: break
        resolved.update(new)
        order.extend(new)
    assert resolved == set(range(len(E2)))
    assert order == [0] + list(range(k-1,0,-1)), (k,order)
    return m,n,len(E1),len(E2),len(E1)+len(E2),w3checks


if __name__ == '__main__':
    for k in range(3,101):
        result=check(k)
        if k <= 10 or k in (20,50,100):
            print('k=%d: m=%d n=%d E1=%d E2=%d rank=%d W3_checks=%d' % ((k,)+result))
    print('98 exact structural and closure checks PASS; proof is uniform in k.')
