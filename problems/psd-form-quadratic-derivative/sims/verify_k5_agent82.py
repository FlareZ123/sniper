#!/usr/bin/env python3
"""Exact covariance identity for the S5 exterior-square sextic theorem.
Only Python standard library. See k5-exterior-square-agent82.md for why
these 462 lattice points suffice for a homogeneous sextic identity.
"""
from itertools import permutations, combinations, combinations_with_replacement
from pathlib import Path
from math import comb

E = tuple(combinations(range(5), 2))
I = tuple(E.index(e) for e in combinations(range(4), 2))
MON = tuple(combinations_with_replacement(range(6), 2))
P = tuple(permutations(range(5)))
PI = {p: i for i, p in enumerate(P)}
INV = tuple(PI[tuple(p.index(j) for j in range(5))] for p in P)


def mul(p, q):
    return PI[tuple(P[p][P[q][j]] for j in range(5))]


def circulation(x):
    y = [0] * 10
    for k, (a, b) in enumerate(combinations(range(4), 2)):
        y[E.index((a, b))] = x[k]
        y[E.index((a, 4))] -= x[k]
        y[E.index((b, 4))] += x[k]
    return tuple(y)


# Signed permutation maps: (gy)_{g(a)g(b)} = y_{ab}, using skew signs.
MAP = []
for p in P:
    m = [None] * 10
    for k, (a, b) in enumerate(E):
        u, v = p[a], p[b]
        m[E.index(tuple(sorted((u, v))))] = (k, 1 if u < v else -1)
    MAP.append(tuple(m))


def act(g, y):
    return tuple(s * y[k] for k, s in MAP[g])


def lattice(n, d):
    if n == 1:
        yield (d,)
    else:
        for a in range(d + 1):
            for b in lattice(n - 1, d - a):
                yield (a,) + b


def verify(data):
    den, pn = data['den'], data['pnum']
    assert type(den) is int and type(pn) is int and den > 0 and 16*pn > den
    terms = []
    for g, q, num in data['sol']:
        assert type(g) is int and 0 < g < 120
        assert len(q) == 21 and all(type(c) is int for c in q)
        assert type(num) is int and num > 0
        terms.append((g, tuple((i,c) for i,c in enumerate(q) if c), num))
    assert terms
    # Three edge-pair representatives, with signs transported by equivariance.
    ij = ((E.index((0,1)), E.index((0,1))),
          (E.index((0,1)), E.index((0,2))),
          (E.index((0,1)), E.index((2,3))))
    G = (3,-1,0)  # 5 times the orthogonal projection onto circulation space
    conj = {g: tuple(mul(mul(h,g), INV[h]) for h in range(120)) for g,_,_ in terms}
    count = 0
    for x in lattice(6,6):
        y = circulation(x)
        R = sum(a*a for a in y)
        assert R > 0
        orb = tuple(act(g,y) for g in range(120))
        XX = tuple(tuple(orb[INV[h]][i] for i in I) for h in range(120))
        Q = tuple(tuple(z[a]*z[b] for a,b in MON) for z in XX)
        cov = {g: tuple(tuple(orb[k][a]*orb[k][b] + orb[INV[k]][a]*orb[INV[k]][b]
                              for a,b in ij) for k in conj[g]) for g in conj}
        S = [240*pn*R**2*y[a]*y[b] for a,b in ij]
        for g,q,num in terms:
            vals = cov[g]
            s0=s1=s2=0
            for u, (v0,v1,v2) in zip(Q,vals):
                w = sum(c*u[i] for i,c in q)**2
                s0 += w*v0; s1 += w*v1; s2 += w*v2
            S[0] += num*s0; S[1] += num*s1; S[2] += num*s2
        assert S == [8*den*R**3*c for c in G], (x,S)
        count += 1
    assert count == comb(11,5) == 462
    print(f'PASS {len(terms)} positive quartic-square seeds; {count} unisolvent nodes; {3*count} exact integer equalities')
    print(f'identity probability p={pn}/{den}; 16p-1 numerator={16*pn-den}')


if __name__ == '__main__':
    lines = Path(__file__).with_name('k5_covariance_agent82.txt').read_text().splitlines()
    den, pn = map(int, lines[0].split())
    terms = []
    for line in lines[1:]:
        g, q, num = line.split()
        terms.append((int(g), list(map(int,q.split(','))), int(num)))
    verify({'den':den, 'pnum':pn, 'sol':terms})
