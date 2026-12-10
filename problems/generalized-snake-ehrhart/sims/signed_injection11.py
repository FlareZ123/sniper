#!/usr/bin/env python3
"""Exact finite diagnostics for the unbounded signed injection theorem."""
from itertools import permutations, product
from math import comb, factorial
from fractions import Fraction

def sign_count(vectors):
    d = {(0,)*len(vectors[0]): 1} if vectors else {(): 1}
    for v in vectors:
        e = d.copy()
        for u, c in d.items():
            w = tuple(x+y for x, y in zip(u, v))
            e[w] = e.get(w, 0)-c
        d = e
    return sum(c for u, c in d.items() if all(x<=0 for x in u))

def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in comps(n-i, k-1):
                yield (i,)+rest

def tail(a, d):
    return comb(a-1, d-1) if 1<=d<=a else 0

def separated_formula(P,Q,A,B,C):
    v=0
    for i in range(P+1):
        for j in range(Q+1):
            d=i-j
            c=(tail(A+C,d) if B==0 else 0) if d>0 else (
                (tail(B+C,-d) if A==0 else 0) if d<0 else int(A+B+C==0))
            v+=comb(P,i)*comb(Q,j)*c
    return v

def vectors(i,j,cuts):
    return tuple(int(i<=p)-int(j<q) if typ==0 else int(j<=q)-int(i<p)
                 for typ,p,q in cuts)

def rook_counts(a,b,cuts):
    d=min(a,b)
    prev=[[1]+[0]*d for _ in range(b+1)]
    for i in range(1,a+1):
        cur=[[1]+[0]*d]
        for j in range(1,b+1):
            ok=all(x<=0 for x in vectors(i,j,cuts))
            cur.append([1]+[prev[j][k]+cur[-1][k]-prev[j-1][k]
                             +ok*prev[j-1][k-1] for k in range(1,d+1)])
        prev=cur
    return prev[b]

def check_board(a,b,cuts):
    m=a+b-1
    hs=rook_counts(a,b,cuts)
    target=sum((Fraction((-1)**k*v,comb(m,k)) for k,v in enumerate(hs)),Fraction())
    s=0
    for f in permutations(range(1,m+1),a):
        v=sign_count([vectors(i,j,cuts) for i,j in enumerate(f,1) if j<=b])
        assert v>=0,(a,b,cuts,f,v)
        s+=v
    assert Fraction(s, factorial(m)//factorial(m-a))==target
    assert (target>0)==bool(cuts)

if __name__=="__main__":
    types=[(1,-1),(-1,1),(-1,0),(0,-1),(-1,-1)]
    ct=0
    for n in range(9):
        for cs in comps(n,5):
            z=sign_count([t for t,c in zip(types,cs) for _ in range(c)])
            assert z==separated_formula(*cs)>=0,(cs,z)
            ct+=1
    print("Signed multiplicity vectors:",ct)
    ct=0
    for a in range(1,5):
        for b in range(1,5):
            check_board(a,b,());ct+=1
            for p,q in product(range(1,a+1),range(1,b+1)):
                check_board(a,b,((0,p,q),));ct+=1
                for r,s in product(range(p+1,a+1),range(1,q)):
                    check_board(a,b,((0,p,q),(1,r,s)));ct+=1
    print("Boards with exact injection expectation:",ct)
    assert sign_count([vectors(i,j,((0,1,2),(0,2,3))) for i,j in enumerate([3,1,2],1)])==-1
    assert sign_count([vectors(i,j,((0,3,4),(1,2,1))) for i,j in enumerate([2,4,5,1],1)])==-1
    print("Both unrestricted-pointwise obstructions reproduced.")
