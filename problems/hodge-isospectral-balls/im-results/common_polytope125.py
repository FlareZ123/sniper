"""Eight vertices/eight tetrahedra on the same convex point set, exact.
All geometry is certified by integer determinant and rational vertex enumeration.
"""
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
from tetrahedron_hodge125 import PAIRS, boundary, signs, det, inverse, dot, spectra, canon

A=PAIRS[0][0]
PERM=(1,0,6,2,5,3,4,7) # B labels to A labels
B=tuple(sorted(tuple(sorted(PERM[v] for v in t)) for t in PAIRS[0][1]))
X=[(0,0,0),(10,0,0),(7,2,12),(8,6,7),(18,1,0),(14,7,2),(0,10,0),(0,0,10)]
H=[(1,*p) for p in X]

def volume(T):return det([H[i] for i in T])

def check(F):
    n=len(X); V=[volume(t) for t in F]
    assert all(V) and len({d*s>0 for d,s in zip(V,signs(F))})==1
    # Enumerate supporting planes by every noncollinear triple; the side
    # tests use exact determinant. The complete sets of points on each
    # supporting plane are precisely the facet vertex sets of the hull.
    hull=set()
    for t in combinations(range(n),3):
        d=[volume((*t,x)) for x in range(n)]
        if any(d) and (min(d)>=0 or max(d)<=0):
            hull.add(tuple(x for x,v in enumerate(d) if v==0))
    bd=boundary(F);cover=Counter()
    for t in bd:
        q=[h for h in hull if set(t)<=set(h)];assert len(q)==1
        cover[q[0]]+=1
    assert set(cover)==hull and all(k==len(t)-2 for t,k in cover.items())
    assert len(hull)==11 and sum(len(h)==4 for h in hull)==1
    assert tuple(sorted((0,1,4,6))) in hull
    # All boundary faces are true hull support triangles. For each pair of
    # tets, enumerate all extreme points of their intersection exactly.
    N=[list(zip(*inverse([H[i] for i in t]))) for t in F]
    total=0
    for a,b in combinations(range(len(F)),2):
        C=N[a]+N[b];common=set(F[a])&set(F[b]);vertices=set()
        for inds in combinations(range(8),3):
            P=inverse([(1,0,0,0),*(C[i] for i in inds)])
            if P is None:continue
            x=tuple(r[0] for r in P)
            if min(dot(c,x) for c in C)>=0:vertices.add(x)
        assert vertices=={H[i] for i in common},(F[a],F[b],vertices,common)
        total+=len(vertices)
    # Cone the boundary triangles from 0 to compute hull volume. The
    # unique quadrilateral is convex, and its two boundary triangles are
    # one of its two diagonal triangulations; all other facets triangular.
    assert all(t in hull or set(t)<=set((0,1,4,6)) for t in bd)
    # In xy plane quadrilateral cyclic order (0,1,4,6), strictly convex.
    order=[0,1,4,6];D=[]
    for i in range(4):
        a,b,c=(X[order[(i+j)%4]] for j in range(3));D.append((b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]))
    assert min(D)>0
    assert {t for t in bd if set(t)<=set(order)} in ({(0,1,6),(1,4,6)},{(0,1,4),(0,4,6)})
    vh=sum(abs(volume((*t,0))) for t in bd)
    assert sum(map(abs,V))==vh
    print('tet six-volumes',V,'hull six-volume',vh,'pair intersection vertices',total,flush=True)
    return hull

if __name__=='__main__':
    assert len(set(A)&set(B))==6
    assert spectra(A)==spectra(B)
    assert canon(A,8)!=canon(B,8)
    h=check(A);assert check(B)==h
    print('support facets',sorted(h),flush=True)
    print('PASS: identical 8-point set and convex hull; boundary diagonal flip',flush=True)
