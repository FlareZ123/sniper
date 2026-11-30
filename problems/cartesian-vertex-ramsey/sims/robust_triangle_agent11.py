#!/usr/bin/env python3
"""Generate every necessary two-good-slice case for the bounded-defect theorem.
Run: python robust_triangle_agent11.py pairs.txt
Uses the standalone earlier short-cycle classifier and standard Python.
"""
from collections import defaultdict
from functools import cache
from itertools import combinations, permutations, product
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

def main(output, union_prefix=None):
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
    if union_prefix is not None:
        three_good_unions(C,F3,P,third,admits,compat_good,output,union_prefix)

def three_good_unions(R4,F3,P,third,admits,compat,output,prefix):
    """Enumerate unions of three good 4D slices, excluding all-parallel."""
    @cache
    def exts(a):
        C = compat(a)
        out = []
        for b in C:
            t = third(a,b)
            if 0 in t: continue
            for c in C:
                if not P[b]&P[c] and admits(t,c):
                    out.append((b,c))
        return out
    def indices(axis,value):
        return [x for x in range(81) if x//3**axis%3==value]
    def restrict(a,inds):
        return sum((a>>x&1)<<i for i,x in enumerate(inds))
    def lift(b,inds):
        return sum((b>>i&1)<<x for i,x in enumerate(inds))
    # First good slice A is last-coordinate layer 0. For two orthogonal
    # slices, their intersections with A are good 3D patterns. Extend each
    # to a good 4D pattern, matching both 2D overlap patterns in layers 1,2.
    count = 0
    with open(prefix+'-orth.txt','w') as out:
        for i,j in combinations(range(4),2):
            for a,b in product(range(3),repeat=2):
                I = indices(i,a); J = indices(j,b)
                K = sorted(set(I)&set(J))
                IK = [I.index(x) for x in K]; JK = [J.index(x) for x in K]
                for A in R4:
                    E = exts(restrict(A,I)); F = exts(restrict(A,J))
                    H = {}
                    for b1,b2 in F:
                        key = (restrict(b1,JK),restrict(b2,JK))
                        H.setdefault(key,[]).append((lift(b1,J),lift(b2,J)))
                    for a1,a2 in E:
                        key = (restrict(a1,IK),restrict(a2,IK))
                        la1,la2 = lift(a1,I),lift(a2,I)
                        for lb1,lb2 in H.get(key,[]):
                            out.write(f'{i} {j} {a} {b} {A} {la1|lb1} {la2|lb2}\n')
                            count += 1
    print('Three orthogonal good slices:',count)
    assert count == 7310
    # Two parallel good slices have already been exhaustively generated.
    # An orthogonal third slice must be good on its own; its intersection
    # with the third layer extends the two known 3D restrictions.
    @cache
    def third_options(a,b):
        if P[a]&P[b]: return ()
        t = third(a,b)
        if 0 in t: return ()
        p = P[a]|P[b]
        return tuple(c for c in F3 if not p&P[c] and admits(t,c))
    pairs = [tuple(map(int,line.split())) for line in open(output)]
    # If all three parallel good layers have no cross square, every pair
    # has disjoint P1 and P2. Enumerate the two remaining layers from the
    # lists compatible with the fixed canonical first layer.
    by_first = defaultdict(list)
    for A,B,k in pairs:
        if k == 0:
            by_first[A].append(B)
    A4 = graph(4)[1]
    total = sum(map(len,by_first.values()))
    triples = 0
    for A,Bs in by_first.items():
        masks = {b:paths(b,A4) for b in Bs}
        for b,c in combinations(Bs,2):
            b1,b2 = masks[b]; c1,c2 = masks[c]
            if not (b1|b2)&(c1|c2):
                triples += 1
    print('All-parallel no-square candidates:',total,'compatible triples:',triples)
    assert total == 289 and triples == 0
    count = 0
    with open(prefix+'-parallel.txt','w') as out:
        for i in range(4):
            for a in range(3):
                I = indices(i,a)
                for A,B,k in pairs:
                    for z in third_options(restrict(A,I),restrict(B,I)):
                        out.write(f'{i} {a} {A} {B} {lift(z,I)}\n')
                        count += 1
    print('Two parallel and one orthogonal good slices:',count)
    assert count == 8296

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2] if len(sys.argv)>2 else None)
