#!/usr/bin/env python3
"""Exact pair-free core-projection and coupled socle census, Agent103."""
import itertools as it
from collections import Counter
from functools import lru_cache

F = list(it.product(range(3), repeat=3))
ZERO = (0, 0, 0)
BASIS = [F.index((1, 0, 0)), F.index((0, 1, 0)), F.index((0, 0, 1))]
EXPECTED = {
    ("fail", 0): 73, ("fail", 2): 1219, ("fail", 3): 870,
    ("fail", 4): 774, (0, 4): 213, (0, 5): 267, (1, 5): 72,
    (2, 2): 309, (2, 3): 510, (2, 4): 1137, (2, 5): 849,
}

@lru_cache(None)
def phi(vs):
    """Socle of six linear forms in F3[X,Y,Z]/(X^3,Y^3,Z^3)."""
    p = {ZERO: 1}
    for v in vs:
        q = {}
        for x, c in p.items():
            for i, t in enumerate(F[v]):
                if t and x[i] < 2:
                    y = list(x)
                    y[i] += 1
                    y = tuple(y)
                    q[y] = (q.get(y, 0) + c*t) % 3
        p = {x:c for x,c in q.items() if c}
        if not p:
            return 0
    return p.get((2, 2, 2), 0)

def solve(P, b):
    """Exact elimination; one solution with free coordinates zero."""
    A = [list(row) + [v] for row,v in zip(P,b)]
    n = len(P)
    r = 0
    piv = []
    for i in range(n):
        k = next((k for k in range(r,n) if A[k][i]), None)
        if k is None:
            continue
        A[k],A[r] = A[r],A[k]
        q = A[r][i]  # 1 and 2 are their own inverses
        A[r] = [v*q % 3 for v in A[r]]
        for k in range(n):
            if k == r:
                continue
            q = A[k][i]
            if q:
                A[k] = [(v-q*w) % 3 for v,w in zip(A[k],A[r])]
        piv.append(i)
        r += 1
    if any(row[-1] for row in A[r:]):
        return None,r
    v = [0]*n
    for i,j in enumerate(piv):
        v[j] = A[i][-1]
    assert all(sum(x*y for x,y in zip(row,v)) % 3 == t for row,t in zip(P,b))
    return v,r

def projection_census():
    h = Counter()
    zero_count = Counter()
    total = 0
    for extra in it.combinations_with_replacement(range(27),5):
        z = tuple(sorted(BASIS + list(extra)))
        if any(sum(F[x][i] for x in z) % 3 for i in range(3)):
            continue
        total += 1
        P = [[0]*8 for _ in range(8)]
        for i,j in it.combinations(range(8),2):
            P[i][j] = P[j][i] = phi(tuple(x for k,x in enumerate(z) if k not in (i,j)))
        a,r = solve(P,[1]*8)
        if a is None:
            h["fail",r] += 1
            continue
        s = sum(a) % 3
        h[s,r] += 1
        zero_count[z.count(0),s] += 1
        assert z.count(0) <= 1
        if s in (0,1):
            assert 0 not in z and len(set(z)) >= 7
        if s == 1:
            assert len(set(z)) == 8
    assert total == 6293 and dict(h) == EXPECTED, (total,h)
    assert zero_count[1,2] == 79 and sum(v for (k,s),v in zero_count.items() if k) == 79
    for p,q in ((1,0),(0,1),(1,1),(1,2),(2,1)):
        assert (p+q+2*p*q) % 3 == 1
    assert [t for t in it.combinations_with_replacement(range(3),3) if sum(t)%3==1] == [(0,0,1),(0,2,2),(1,1,2)]
    print("normalized projection census",total, sorted(h.items(),key=str))
    print("zero projection survivors", sorted(zero_count.items()))

def mask(xs):
    return sum(1<<g for g in xs)

def socle_cosets():
    C = mask((1,2,3))
    W = {0,1,2,3}
    groups = [set(x^w for w in W) | set(x^28^w for w in W) for x in (4,8,12)]
    rows = [mask(g for g in range(1,28) if (a&g).bit_count()%2) for a in range(1,32)]
    half = [r.bit_count()//2 for r in rows]

    def leaders(J):
        ties = [J]
        for r,h in zip(rows,half):
            d = (J&r).bit_count()
            if d > h:
                return None
            if d == h:
                ties.append(J^r)
        return tuple(sorted(ties))

    unique = set()
    for R in groups:
        for g in R:
            J = C | mask(R-{g})
            assert leaders(J) == (J,)
            unique.add((J,))
    coupled = set()
    triples = 0
    for p,q in it.product(sorted(groups[0]),sorted(groups[1])):
        r = p^q
        assert r in groups[2]
        ps = [p,q,r]
        triples += 1
        Fs = [{v^w for w in W} for v in ps]
        Gs = [groups[i]-Fs[i] for i in range(3)]
        for i in range(3):
            j,k = [x for x in range(3) if x != i]
            J = C | mask(ps) | mask(Gs[i])
            K = C | (1<<ps[i]) | mask(Fs[j]-{ps[j]}) | mask(Fs[k]-{ps[k]})
            key = tuple(sorted((J,K)))
            assert leaders(J) == key and leaders(K) == key
            coupled.add(key)
    assert triples == 64 and len(unique) == 24 and len(coupled) == 192
    # Complete census of cosets with all minimum leaders containing the core.
    actual = set()
    for E in it.combinations(range(4,28),7):
        J = C | mask(E)
        key = leaders(J)
        if key and all((v&C)==C for v in key):
            actual.add(key)
    assert actual == unique | coupled, (len(actual), len(unique),len(coupled))
    print("core-containing leader cosets", len(unique),len(coupled),len(actual))

if __name__ == "__main__":
    projection_census()
    socle_cosets()
    print("PASS")
