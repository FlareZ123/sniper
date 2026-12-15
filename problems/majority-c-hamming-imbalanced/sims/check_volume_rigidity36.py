#!/usr/bin/env python3
"""Exact scalar and small support checks for the volume-rigidity theorem.
No external dependencies. These finite checks are not a proof of the graph theorem.
"""
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import prod


def greedy(factors, d):
    n = 1
    for t in sorted(factors, reverse=True):
        u = min(max(d, 0), t - 1)
        n *= u + 1
        d -= u
    assert d <= 0
    return n


def split(h, r, J):
    d, B = h - 1, 1
    for n in sorted((r,) + J, reverse=True):
        if n - 1 > d:
            break
        B *= n
        d -= n - 1
    k = d + 1
    J0 = tuple(n for n in J if n >= k)
    J1 = tuple(n for n in J if n < k)
    assert r * prod(J0) % B == 0
    b, s = divmod(r * prod(J0) // B, k)
    return B, k, b, s, J0, J1


def gain(h, r, J):
    if r == 0 or sum(n - 1 for n in J) < h - r:
        return 0
    _, k, b, s, _, J1 = split(h, r, J)
    assert k < h
    return b * prod(J1) + gain(k, s, J1)


def check_profile(h, r, J, A=()):
    a = h - r
    D = sum(n - 1 for n in A) + h - 1
    deg = sum(n - 1 for n in J)
    N, AV = prod(J), prod(A)
    C = greedy((r,) + J, h - 1)
    B, k, b, s, J0, J1 = split(h, r, J)
    G = gain(h, r, J)
    slack = r * N - C * G
    assert C == B * k >= 2 * (h - 1) > h
    assert slack >= 0 and (slack == 0) == (s == 0)
    assert (slack == 0) == (r * prod(J0) % C == 0)
    delta = min(r, C - h)
    gamma = min([Q(C - h)] + [Q(C - r) - Q(a, a-j) * (Q(C, greedy(J, j)) - r)
                              for j in range(1, a)])
    assert gamma >= delta > 0
    equal = []
    for j in range(1, deg + 1):
        P = greedy(J, j)
        w = Q(greedy(A + (h,), max(D - j, 0)), AV)
        excess = max(0, min(w, h) - r)
        g = w + Q(C - h, a) * excess
        reduced = w + (C - gamma - h) / a * excess
        assert P * g >= C and P * reduced >= C
        if P * g == C:
            assert a <= j <= h-1 and w == h-j
            assert h-j in {1, r, k}
            equal.append(j)
        if j < a or j >= h:
            assert P*g > C
    return C, gamma, equal, slack


def small_supports():
    tests = tight = 0
    for J in ((2,), (3,), (2,2), (3,2), (4,2), (3,3), (2,2,2), (3,2,2)):
        verts = list(product(*(range(n) for n in J)))
        adj = [sum(1 << z for z, v in enumerate(verts)
                   if sum(x != y for x, y in zip(u, v)) == 1) for u in verts]
        for h in range(max(J)+1, max(J)+5):
            for r in range(max(1, h-sum(n-1 for n in J)), h):
                C, gamma, _, _ = check_profile(h,r,J)
                a=h-r
                for mask in range(1, 1 << len(verts)):
                    if mask.bit_count() < 2: continue
                    ds=[(mask & adj[i]).bit_count() for i in range(len(verts)) if mask>>i&1]
                    weights=[max(1,h-d) for d in ds]
                    full=sum(Q(w)+Q(C-h,a)*max(0,w-r) for w in weights)
                    reduced=sum(Q(w)+(C-gamma-h)/a*max(0,w-r) for w in weights)
                    assert full>=C and reduced>=C
                    tests+=1
                    if full==C:
                        tight+=1
                        assert min(ds)>=a and max(ds)<=h-1
    return tests,tight


def majority_witness():
    # Coordinates (A, long-row, long-col, short-row, short-col).
    factors = (9,7,7,4,4)
    colors = {}
    for x in product(*(range(n) for n in factors)):
        A,i,j,y,z=x
        if j != 0:
            c=("row",i,y,z)
        elif i != 0:
            c=("column",y,z)
        elif (y,z)!=(0,0):
            c=("cross",)
        else:
            c=("row",0,y,z)
        colors[x]=c
    deg = {}
    for x,c in colors.items():
        d=0
        for axis,n in enumerate(factors):
            for v in range(n):
                if v==x[axis]: continue
                q=x[:axis]+(v,)+x[axis+1:]
                d+=colors[q]==c
        deg[x]=d
    classes=set(colors.values())
    cross=[x for x,c in colors.items() if c==("cross",)]
    assert len(classes)==129 and min(deg.values())==13
    assert len(cross)==135 and min(deg[x] for x in cross)==13 and max(deg[x] for x in cross)==14
    assert check_profile(6,1,(4,4),(9,))[:2]==(12,Q(19,4))
    return len(colors),len(classes)


def main():
    profiles=0
    example=None
    for h in range(3,11):
        for d in range(1,4):
            for J in combinations_with_replacement(range(2,h),d):
                for r in range(max(1,h-sum(n-1 for n in J)),h):
                    for A in ((), (h+1,), (h+2,h)):
                        C,gamma,eq,slack=check_profile(h,r,J,A)
                        profiles+=1
                        if example is None and 0<slack<gamma:
                            example=(h,r,J,C,gamma,slack)
    tests,tight=small_supports()
    witness=majority_witness()
    print(f"PASS {profiles} exact profiles; {tests} support masks, {tight} tight; positive slack/no-loss example: {example}; majority witness {witness}")


if __name__ == '__main__':
    main()
