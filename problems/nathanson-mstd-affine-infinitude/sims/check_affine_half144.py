#!/usr/bin/env python3
"""Exact diagnostic for the affine-basis dimension bound (Agent144).
All points are integer vectors with coordinate sum scale.  The basis is
scale times the coordinate vectors.  No floating point or search cutoff is
used in any claimed inequality; finite cases are regression diagnostics.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from random import Random
from math import comb

def add(x,y): return tuple(a+b for a,b in zip(x,y))
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def neg(x): return tuple(-a for a in x)
def canon(x): return min(x,neg(x))

def check(b,scale,C):
    B=[tuple(scale*(i==j) for j in range(b)) for i in range(b)]
    C=sorted(set(C)-set(B)); A=B+C; m=len(C); k=len(A)
    assert all(sum(x)==scale for x in A)
    roots={sub(x,y) for x,y in permutations2(B)}
    basis_sums={add(x,y):(i,j) for i,x in enumerate(B) for j,y in enumerate(B) if i<=j}
    nv=Counter(sub(x,y) for x in C for y in B)
    L=b*m-len({canon(v) for v in nv})
    u=sum(n for v,n in nv.items() if v in roots)
    R=set(); Q=set(); T=set()
    for i,j in combinations(range(m),2):
        x,y=C[i],C[j]
        if sub(x,y) in roots: R.add((i,j))
        s=add(x,y)
        if s in basis_sums:
            Q.add((i,j)); h,l=basis_sums[s]
            if h!=l and all(nv[v]==nv[neg(v)]==1 for v in (sub(x,B[h]),sub(x,B[l]))):
                T.add((i,j))
    I=R&Q; IT=I&T; M=comb(m,2)-len(R|Q)
    p=sum(add(x,x) in basis_sums for x in C)
    nZ=sum(all(a%scale==0 for a in x) for x in C)
    N={i for e in I for i in e if min(C[i])<0}
    J=sum(0<nv[v]<=2 and 0<nv[neg(v)]<=2 for v in {canon(v) for v in nv})
    assert sum(comb(n,2) for n in nv.values())==len(R)
    assert L<=len(R)+J
    assert 2*J<=3*len(Q)+len(T)+2*p
    assert len(T)<=M+m+len(IT)
    assert 2*len(I)+len(IT)<=3*len(N)
    assert not any(all(a%scale==0 for a in C[i]) for i in N)
    assert not any(add(C[i],C[i]) in basis_sums for i in N)
    assert u<=2*nZ
    assert len(N)+p+nZ<=m
    assert 2*len(I)+len(IT)+2*p+2*u<=4*m
    sums={add(x,y) for x,y in combinations_with_replacement(A,2)}
    diffs={sub(x,y) for x,y in product(A,repeat=2)}
    delta=len(diffs)-len(sums); base=(k-1)*(k-2)//2
    assert delta>=base-2*m*m-3*m+M,(A,delta,base-2*m*m-3*m+M)
    if delta<0: assert 2*(b-1)<=k
    return delta<0

def permutations2(B):
    return ((x,y) for x,y in product(B,repeat=2) if x!=y)

def half_integral_universe(b):
    es=[tuple(int(i==j) for j in range(b)) for i in range(b)]
    pts=set(add(x,y) for x,y in combinations_with_replacement(es,2))
    pts.update(sub(add(add(x,y),z),w) for x,y,z,w in product(es,repeat=4))
    return sorted(pts-{add(e,e) for e in es})

def main():
    count=positives=0
    # Complete small universe: all half-integral I-edge types for b=3,
    # supplemented by integer cross-root collisions.
    U=half_integral_universe(3)
    for n in range(min(5,len(U))+1):
        for C in combinations(U,n):
            positives+=check(3,2,C); count+=1
    # All four-point type-A clique subconfigurations, with midpoint and
    # integer decorations.
    U=half_integral_universe(4)
    clique=[tuple(-1 if i==j else 1 for i in range(4)) for j in range(4)]
    for n in range(5):
        for C in combinations(clique,n):
            for x in U:
                positives+=check(4,2,list(C)+[x]); count+=1
    rng=Random(14420261215)
    for _ in range(8000):
        b=rng.randrange(2,9); scale=rng.choice([1,2,2,3,4]); C=[]
        for j in range(rng.randrange(1,17)):
            if scale%2==0 and rng.random()<0.65:
                x=[0]*b
                for _ in range(3): x[rng.randrange(b)]+=scale//2
                x[rng.randrange(b)]-=scale//2
            else:
                x=[rng.randrange(-2*scale,2*scale+1) for _ in range(b-1)]
                x.append(scale-sum(x))
            C.append(tuple(x))
        positives+=check(b,scale,C); count+=1
    # Literal Conway MSTD positive control: choose affine basis 0,14.
    positives+=check(2,14,[(14-x,x) for x in [0,2,3,4,7,11,12,14]])
    count+=1
    assert positives>0
    print(f'PASS {count} exact configurations; {positives} MSTD positive controls/cases')

if __name__=='__main__': main()
