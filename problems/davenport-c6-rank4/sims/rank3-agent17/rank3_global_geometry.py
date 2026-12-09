#!/usr/bin/env python3
"""Exact small geometry certificates for the all-compressions-rank-three obstruction.
No external libraries. Coordinates and row reductions are in F_5.
"""
from itertools import permutations, product, combinations
from collections import Counter

p=5
Y=(17,23,55,80,68,93)

def vec(n): return (n%5,n//5%5,n//25)
def mat(ys): return tuple(zip(*(vec(y) for y in ys)))
def dot(a,b): return sum(x*y for x,y in zip(a,b))%p
def mv(M,x): return tuple(dot(r,x) for r in M)
def neg(x): return tuple(-a%p for a in x)

def rref(M):
    A=[list(row) for row in M]; n=len(A[0]); r=0
    for j in range(n):
        k=next((k for k in range(r,len(A)) if A[k][j]%p),None)
        if k is None: continue
        A[r],A[k]=A[k],A[r]
        v=pow(A[r][j],-1,p); A[r]=[v*x%p for x in A[r]]
        for k in range(len(A)):
            if k!=r:
                s=A[k][j]; A[k]=[(x-s*y)%p for x,y in zip(A[k],A[r])]
        r+=1
        if r==len(A): break
    return tuple(tuple(row) for row in A[:r])

def variants():
    # Common duplicate direction already fixed. Row permutations and an even
    # number of pair reversals are all remaining index symmetries.
    out=set()
    for perm in permutations(range(3)):
        for b,c in product(range(2),repeat=2):
            flips=(b,c,b^c)
            out.add(tuple(Y[2*perm[r]+(s^flips[r])] for r in range(3) for s in range(2)))
    return sorted(out)

V=variants();assert len(V)==24
points3=list(product(range(p),repeat=3))
points4=list(product(range(p),repeat=4))

def normalized(v): return any(v) and next(x for x in v if x)==1

def affine_line(Q,t):
    # Enumerate independently of row reduction; every returned preimage is
    # exactly one affine line because Q has rank three.
    L=tuple(x for x in points4 if mv(Q,x)==t)
    assert len(L)==5
    return L

# Covariance obstruction: a doubled singleton always obeys
# 1-a_y-T(a,a,e_y)=0. Here T(a,a,e_y)=4*a_x^2+a_y^2.
for n in Y:
    x,y,z=(2*a%p for a in vec(n))
    assert (1-y-4*x*x-y*y)%p==0
    x,y,z=vec(n)
    assert (x*x*x+2*x*x*y+3*x*z*z+y*y*y)%p!=0
assert (13-0-4)%p!=0

hist=Counter();interhist=Counter();centers_hist=Counter()
for missing in range(6):
    I=[i for i in range(6) if i!=missing]
    P0=mat([Y[i] for i in I]); rr0=rref(P0); assert len(rr0)==3
    # W = 3: identify actual fixed vectors with their original projections.
    centers=set()
    for y in V:
        P=mat([y[i] for i in I])
        if rref(P)!=rr0:continue
        # P=Q P0. Since rank(P0)=3, Q is unique and invertible.
        Q=tuple(next(v for v in points3 if tuple(sum(v[k]*P0[k][i] for k in range(3))%p for i in range(5))==tuple(row)) for row in P)
        assert len(rref(Q))==3
        center=next(v for v in points3 if mv(Q,v)==vec(y[missing]))
        centers.add(center)
    t0=vec(Y[missing]); assert t0 in centers and centers<={t0,neg(t0)}
    centers_hist[len(centers)]+=1
    print('W3 active',missing,'centers',sorted(centers))
    # W = 4: a unique actual relation among the five fixed vectors, hence a
    # line in the two-dimensional projected relation space of P0.
    relations=[v for v in product(range(p),repeat=5) if normalized(v) and not any(mv(P0,v))]
    assert len(relations)==6
    for rel in relations:
        pivot=next(i for i,x in enumerate(rel) if x)
        basis=[i for i in range(5) if i!=pivot]
        lines=set()
        for y in V:
            P=mat([y[i] for i in I])
            if any(mv(P,rel)):continue
            # The four fixed vectors in 'basis' form an actual basis; P's
            # columns at those positions define the quotient map.
            Q=tuple(tuple(row[i] for i in basis) for row in P)
            assert len(rref(Q))==3
            lines.add(affine_line(Q,vec(y[missing])))
        lines=sorted(lines);assert 1<=len(lines)<=4
        ni=sum(bool(set(l)&set(m)) for l,m in combinations(lines,2))
        assert ni<=2
        # Independent literal adjacency check: any distinct x,y with >=2
        # common neighbours lie on an allowed line; their common neighbours
        # are exactly that line. This suffices for the biclique argument.
        U=set().union(*(set(l) for l in lines))
        N={x:set().union(*(set(l) for l in lines if x in l)) for x in U}
        for x,y in combinations(U,2):
            common=N[x]&N[y]
            if len(common)>=2:
                containing=[set(l) for l in lines if x in l and y in l]
                assert len(containing)==1 and common==containing[0]
        hist[len(lines)]+=1;interhist[(len(lines),ni)]+=1
        print('W4 active',missing,'relation',rel,'lines',len(lines),'intersections',ni)
print('PASS: W3 center counts',sorted(centers_hist.items()),'W4 line counts',sorted(hist.items()),'intersection counts',sorted(interhist.items()))
