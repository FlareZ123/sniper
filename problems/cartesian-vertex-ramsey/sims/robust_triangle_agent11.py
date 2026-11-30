#!/usr/bin/env python3
"""Generate every necessary two-good-slice case for the bounded-defect theorem.
Run: python robust_triangle_agent11.py pairs.txt
Uses the standalone earlier short-cycle classifier and standard Python.
"""
from collections import defaultdict
from functools import cache
from itertools import permutations, product
import sys
from check_triangle_upper_agent11 import graph, cycle_masks, valid, profile, orbit_reps

def paths(b, adj):
    """Color-marked distinct endpoint pairs for lengths 1 and 2, separately."""
    N = len(adj)
    p1 = p2 = 0
    for x in range(N):
        a = b >> x & 1
        for y in adj[x]:
            if b >> y & 1 == a:
                if y > x:
                    p1 |= 1 << (x*N+y+a*N*N)
                for z in adj[y]:
                    if z > x and b >> z & 1 == a:
                        p2 |= 1 << (x*N+z+a*N*N)
    return p1,p2

def main(output):
    L2,A2 = graph(2)
    M2 = cycle_masks(A2)
    F2 = [b for b in range(512) if valid(b,M2)]
    assert len(F2) == 72
    L3,A3 = graph(3)
    M3 = cycle_masks(A3)
    F3 = sorted(a|(b<<9)|(c<<18) for a,b,c in product(F2,repeat=3)
                if valid(a|(b<<9)|(c<<18), M3))
    assert len(F3) == 7056
    R3,sizes = orbit_reps(F3,3)
    assert len(R3) == 5
    F2set = set(F2)
    T = {(a,b):sum(1<<c for c in range(8) if a|(b<<3)|(c<<6) in F2set)
         for a,b in product(range(8),repeat=2)}
    P1 = {}; P2 = {}; P = {}
    for b in F3:
        P1[b],P2[b] = paths(b,A3)
        P[b] = P1[b]|P2[b]
    Q = {b:profile(b,L3) for b in F3}
    @cache
    def compat_good(a):
        return tuple(b for b in F3 if not P[a]&P[b])
    @cache
    def compat_hex(a):
        return tuple(b for b in F3 if not P2[a]&P2[b])
    @cache
    def third(a,b):
        return tuple(T[x,y] for x,y in zip(Q[a],Q[b]))
    def admits(t,c):
        return all(mask>>z&1 for mask,z in zip(t,Q[c]))
    def good_extensions(C0,C1,C2,ordered=False):
        for b0 in C0:
            for i,b1 in enumerate(C1):
                if P[b0]&P[b1]: continue
                t = third(b0,b1)
                if 0 in t: continue
                p = P[b0]|P[b1]
                for b2 in (C2[i+1:] if ordered else C2):
                    if not p&P[b2] and admits(t,b2):
                        yield b0|(b1<<27)|(b2<<54)

    R4 = []
    for a in R3:
        C = compat_good(a)
        R4.extend(good_extensions((a,),C,C,True))
    assert len(R4) == 175
    # Inverse group-action table: every map taking a 3D pattern to its orbit rep.
    inverse = defaultdict(list)
    perms = list(permutations(range(3)))
    X = list(product(range(3),repeat=3))
    for perm in perms:
        for maps in product(perms,repeat=3):
            inv = [0]*27
            for x in X:
                i = sum(x[k]*3**k for k in range(3))
                j = sum(maps[k][x[perm[k]]]*3**k for k in range(3))
                inv[j] = i
            for a in R3:
                for c in range(2):
                    b = sum(((a>>inv[j]&1)^c)<<j for j in range(27))
                    inverse[b].append((a,tuple(inv),c))
    assert len(inverse) == 7056
    assert sum(map(len,inverse.values())) == 12960
    def canonical4(a):
        best = None
        for ax in range(4):
            old = [i for i in range(4) if i!=ax]
            inds = [sum(x[k]*3**old[k] for k in range(3))
                    for x in sorted(X,key=lambda x:sum(x[k]*3**k for k in range(3)))]
            S = [sum((a>>(j+t*3**ax)&1)<<i for i,j in enumerate(inds))
                 for t in range(3)]
            for i,s in enumerate(S):
                for r,inv,c in inverse[s]:
                    b = [sum(((S[k]>>j&1)^c)<<inv[j] for j in range(27))
                         for k in range(3) if k!=i]
                    b.sort()
                    v = r|(b[0]<<27)|(b[1]<<54)
                    if best is None or v<best: best=v
        return best
    C = sorted({canonical4(a) for a in R4})
    assert len(C) == 17
    print('Good 4D orbits:',len(C),flush=True)
    L4,A4 = graph(4)
    B27 = (1<<27)-1
    count = small = 0
    with open(output,'w') as out:
        for a in C:
            aa = [(a>>(27*i))&B27 for i in range(3)]
            ap1,ap2 = paths(a,A4)
            for b in good_extensions(*(compat_hex(x) for x in aa)):
                bp1,bp2 = paths(b,A4)
                if ap2&bp2: continue
                cost = (ap1&bp1).bit_count()
                out.write(f'{a} {b} {cost}\n')
                count += 1
                small += cost<=3
    print('Compatible good ordered pairs:',count,'with <=3 cross squares:',small)
    assert (count,small) == (2205,1043)

if __name__ == '__main__':
    main(sys.argv[1])
