#!/usr/bin/env python3
"""Exact certificate for the 5-dimensional shifted orbit polytope.
No external libraries; no floating-point arithmetic; no vertex search oracle.
"""
from fractions import Fraction as F
from itertools import combinations
from math import gcd,lcm
from functools import reduce

# Permutations act by a[g[i]], with infinity indexed by 5.
def group():
    gens=((1,2,3,4,0,5),(5,4,2,3,1,0))
    G={tuple(range(6))}; todo=list(G)
    while todo:
        a=todo.pop()
        for b in gens:
            c=tuple(a[b[i]] for i in range(6))
            if c not in G:G.add(c);todo.append(c)
    assert len(G)==60
    return sorted(G)

def act(a,g):return tuple(a[i] for i in g)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def canonical(n,d):
    assert d>0
    k=reduce(gcd, (d,*n));return tuple(x//k for x in n),d//k

# Integer numerators of vertex x, correction w, common denominator.
REPS=(
    ((-5,1,1,1,1,1),(-5,1,1,1,1,1),12),
    ((-1,0,0,0,1,0),(-2,1,1,1,-2,1),3),
    ((-7,-1,5,-1,5,-1),(-19,11,-7,11,-7,11),24),
    ((-4,-1,-1,2,2,2),(-8,7,7,-2,-2,-2),12),
    ((-23,-5,1,13,1,13),(-41,37,19,-17,19,-17),66),
    ((-4,-4,5,-1,5,-1),(-6,-6,-3,9,-3,9),21),
    ((-7,-7,5,5,-1,5),(-5,-5,-5,-5,25,-5),30),
)

# cofactor of a 5 by 6 matrix, computed by exact Bareiss elimination.
def det(M):
    M=[list(a) for a in M];n=len(M);prev=1;sgn=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if M[i][k]),None)
        if i is None:return 0
        if i!=k:M[k],M[i]=M[i],M[k];sgn=-sgn
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                q=M[i][j]*p-M[i][k]*M[k][j]; assert q%prev==0
                M[i][j]=q//prev
        for i in range(k+1,n):M[i][k]=0
        prev=p
    return sgn*M[-1][-1]

def cross5(rows):
    assert len(rows)==5
    return tuple((-1)**j*det([[r[k] for k in range(6) if k!=j] for r in rows]) for j in range(6))

G=group(); orbit=sorted({act((-2,1,1,1,0,-1),g) for g in G})
assert len(orbit)==60 and len(set(orbit)|{mul(-1,a) for a in orbit})==120
assert all(sum(a)==0 and dot(a,a)==8 for a in orbit)
P=[(a,s) for s in (1,-1) for a in [mul(s,b) for b in orbit]]
V={canonical(mul(e,act(x,g)),d) for x,w,d in REPS for g in G for e in (1,-1)}
assert len(V)==312
R=(1,1,1,1,1,1)
# Check exact vertex, active-shift compatibility, and every possible tangent ray.
# Rank 6 for R plus 5 active rows certifies a vertex in H.
# At an extreme ray of a pointed full-dimensional tangent cone in H,
# 4 independent active inequalities (with R) become equalities. Thus all
# candidates arise from the cofactor vector of one such 5x6 matrix.
counts=[]
for x,w,d in REPS:
    assert sum(x)==sum(w)==0
    active=[]
    for a,s in P:
        gap=d-dot(a,x); delta=dot(a,w)-s*d
        assert gap>=0 and abs(delta)<=5*gap  # works for both signs of t, |t|<=1/5
        if not gap:active.append(a)
    assert any(det([R,*c]) for c in combinations(active,5))
    rays=set()
    for c in combinations(active,4):
        r=cross5([R,*c]);k=reduce(gcd,r)
        if not k:continue
        r=tuple(z//k for z in r)
        for e in (1,-1):
            u=mul(e,r)
            if all(dot(a,u)<=0 for a in active):rays.add(u)
    assert rays
    for u in rays:
        bounds=[F(d-dot(a,x),d*dot(a,u)) for a,s in P if dot(a,u)>0]
        assert bounds and min(bounds)>0
        h=min(bounds)
        y=tuple(F(z,d)+h*e for z,e in zip(x,u))
        D=lcm(*(z.denominator for z in y));Y=tuple(int(z*D) for z in y)
        assert canonical(Y,D) in V
    cnt=len({canonical(mul(e,act(x,g)),d) for g in G for e in (1,-1)})
    counts.append((cnt,len(active),len(rays)))
assert sum(r[0] for r in counts)==len(V)
# All positive normal sums vanish: needed for obstruction to any symmetry center.
assert tuple(map(sum,zip(*orbit)))==(0,)*6
print('orbit size',len(orbit),'signed normals',len(P),'vertices',len(V))
print('orbit size, active constraints, extreme rays:')
for row in counts:print(*row)
print('EXACT PASS: closed vertex set, compatibility, uniform |t|<=1/5 slack')
