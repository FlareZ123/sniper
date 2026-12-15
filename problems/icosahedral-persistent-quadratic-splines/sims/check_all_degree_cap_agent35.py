#!/usr/bin/env python3
"""Independent finite-field lower-rank certificates plus exact Q(phi) checks.

The companion analytic proofs give the upper rank bounds and universal
viewpoint quantifier. Finite samples here are diagnostics, not the proof.
"""
from check_affine_skew_agent35 import (
    Q, F, t, P, E, faces, zero, add, sub, scale, dot, cross,
    vsum, P2, E2, face, f, n, h, eps, delta, cap
)
from itertools import combinations, product

def residue(x, p, a):
    x = Q(x)
    return (x.a.numerator * pow(x.a.denominator, -1, p) +
            x.b.numerator * pow(x.b.denominator, -1, p) * a) % p

def phi_root(p):
    return next(a for a in range(p) if (a*a-a-1) % p == 0)

def rank_mod(A, p, determinant=False):
    A = [[x % p for x in row] for row in A]
    i = 0
    d = 1
    for j in range(len(A[0])):
        k = next((k for k in range(i, len(A)) if A[k][j]), None)
        if k is None:
            continue
        if k != i:
            A[k], A[i] = A[i], A[k]
            d = -d
        z = A[i][j]
        d = d*z % p
        inv = pow(z, -1, p)
        A[i] = [x*inv % p for x in A[i]]
        for k in range(i+1, len(A)):
            z = A[k][j]
            if z:
                A[k] = [(x-z*y) % p for x,y in zip(A[k],A[i])]
        i += 1
        if i == len(A):
            break
    if determinant:
        assert len(A) == len(A[0])
        return d % p if i == len(A) else 0
    return i

# Fixed source cubic minor, independently computed, with actual face indexing.
p,a = 11,4
Pmod = [[residue(x,p,a) for x in v] for v in P]
for F0 in faces:
    cols = [e for e in sorted(E) if not set(e) <= set(F0)]
    rows = [(i,k) for i in range(12) if i not in F0 for k in range(3)]
    A = [[Pmod[j][k] if i == l else Pmod[l][k] if i == j else 0
          for l,j in cols] for i,k in rows]
    assert len(A) == len(A[0]) == 27
    assert rank_mod(A,p,True) in (5,6)
print("PASS: fixed cubic 27x27 minors, all 20 faces, exact mod 11")

# Explicit extra infinity stress W, x=0 plane.
W = [[Q(0) for _ in P] for _ in P]
def set_edge(u,v,w):
    i,j = P.index(u),P.index(v)
    assert tuple(sorted((i,j))) in E
    W[i][j] = Q(w); W[j][i] = -Q(w)
for a,b,s in product((-1,1), repeat=3):
    A=(Q(0),Q(a),b*t); B=(Q(s),a*t,Q(0)); C=(s*t,Q(0),Q(b))
    set_edge(A,B,s*a*b)
    set_edge(A,C,-s*a*b*t*t)
    set_edge(B,C,s*a*b*t)
for i,v in enumerate(P):
    assert sum(W[i]) == 0
    got = tuple(sum(W[i][j]*P[j][k] for j in range(12)) for k in range(3))
    if v[0] == 0:
        a = 1 if v[1] == 1 else -1
        b = 1 if v[2] == t else -1
        assert got == (-4*a*b*t,Q(0),Q(0))
    else:
        assert got == zero
print("PASS: exact non-affine infinity stress")

def gmat(V, edges):
    A = []
    for i,j in sorted(edges):
        row = [Q(0)]*(3*len(V))
        row[3*i:3*i+3]=V[j]
        row[3*j:3*j+3]=scale(V[i],-1)
        A.append(row)
    return A

def check_rank(A, want):
    rs=[]
    for p in (1009,1019,1031,1039):
        a=phi_root(p)
        try:
            B=[[residue(x,p,a) for x in row] for row in A]
        except ValueError:
            continue
        rr=rank_mod(B,p)
        rs.append((p,rr))
        assert rr <= want, (rr,want)
        if rr == want:
            return
    raise AssertionError((want,rs))

for c in P:
    check_rank(gmat([sub(v,c) for v in P],E),25)
normals=[]
for i,j in combinations(range(12),2):
    u=cross(P[i],P[j])
    if not any(u) or any(not any(cross(u,v)) for v in normals):
        continue
    normals.append(u)
assert len(normals)==15
for u in normals:
    assert sum(dot(u,v)==0 for v in P)==4
    e=(Q(1),Q(0),Q(0))
    if not any(cross(u,e)):
        e=(Q(0),Q(1),Q(0))
    l=cross(u,e); r=cross(u,l)
    V=[(dot(v,l),dot(v,r),Q(1)) for v in P]
    check_rank(gmat(V,E),26)
print("PASS: all 12 vertex and 15 infinity exceptional rank certificates")

# The actual two-cap example from the companion exact checker.
# Check the additional nonadjacent-pair halfspaces in both inverse charts.
def inverse_cap(y):
    zp=(dot(n,y)-h)/h
    assert (delta-zp).sign()>0
    z=eps*zp/(delta-zp)
    pt=add(f,scale(sub(sub(y,f),scale(f,zp)),(eps+z)/eps))
    return sub(pt,scale(f,z))

for v in P:
    assert inverse_cap(cap(v))==v
for pp in (P2,[inverse_cap(v) for v in P2]):
    for i,j in combinations(range(12),2):
        if (i,j) in E: continue
        diffs=[2*t-dot(add(P[i],P[j]),v) for v in pp]
        assert all(d.sign()>=0 for d in diffs)
        assert sum(d==0 for d in diffs)<=2
print("PASS: exact two-cap nonadjacent-pair halfspace invariants")

# Degree-three cofactor incidence matrix. The modular rank is a rigorous
# lower bound in Q(phi); the analytic local ideal count bounds it above.
mon3=[(i,j,3-i-j) for i in range(4) for j in range(4-i)]
mi={e:i for i,e in enumerate(mon3)}
def D3(vertices,edges,c):
    V=[sub(v,c) for v in vertices]
    A=[[Q(0) for _ in range(3*len(edges))] for _ in range(10*len(vertices))]
    for e,(i,j) in enumerate(sorted(edges)):
        l=cross(V[i],V[j])
        assert any(l)
        for k,a,b in product(range(3),repeat=3):
            ex=[0,0,0]
            for z in (k,a,b): ex[z]+=1
            r=mi[tuple(ex)]; val=l[a]*l[b]
            A[10*i+r][3*e+k]+=val
            A[10*j+r][3*e+k]-=val
    return A

for F0 in faces:
    # A noncentral relative-interior face sample, so the face is degenerate.
    c=scale(vsum([scale(P[j],i+1) for i,j in enumerate(F0)]),Q(F(1,6)))
    check_rank(D3(P,E,c),74)
print("PASS: cubic cofactor rank 74 at noncentral samples of all 20 interface planes")
for c in (zero,f,cap(zero)):
    check_rank(D3(P2,E2,c),137)
print("PASS: two-cap cubic cofactor rank 137 at old centre, interface centroid, new centre")
