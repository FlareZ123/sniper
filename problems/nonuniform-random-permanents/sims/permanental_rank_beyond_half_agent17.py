#!/usr/bin/env python3
"""Finite diagnostics for the beyond-half-width proof (prime fields)."""
from itertools import product, combinations
from fractions import Fraction
from random import Random
from permanental_rank_halfwidth_agent17 import per, cof, rank

def minor(A, I, J, q):
    return per([[A[i][j] for j in J] for i in I], q)

def prank(A, m, q):
    for r in range(min(len(A), m), 0, -1):
        for I in combinations(range(len(A)),r):
            for J in combinations(range(m),r):
                if minor(A,I,J,q):
                    return r
    return 0

def core(B,m,q):
    I=range(m-2)
    return [[0 if j==k else minor(B,I,[u for u in range(m) if u not in (j,k)],q)
             for k in range(m)] for j in range(m)]

def mv(T,x,q):
    return [sum(a*b for a,b in zip(row,x))%q for row in T]

def first_core():
    out=[]
    for q,m in [(3,2),(3,3),(3,4),(5,3)]:
        rows=list(product(range(q),repeat=m))
        z=0;pred=0;checks=0
        for f in product(range(q),repeat=(m-2)*m):
            B=[list(f[i*m:(i+1)*m]) for i in range(m-2)]
            T=core(B,m,q);pred+=q**(m-rank(T,q))
            for x in rows:
                c=cof(B+[list(x)],q)
                assert mv(T,x,q)==c
                z+=not any(c);checks+=1
        assert z==pred
        out.append((q,m,checks,Fraction(z,q**((m-1)*m))))
    return out

def prefix_pivots():
    rng=Random(170620);checks=0
    for q,m in [(3,2),(3,3),(3,4),(5,3),(5,4)]:
        rows=list(product(range(q),repeat=m))
        for t in range(m-1):
            for k in range(25):
                B=[[rng.randrange(q) if (k%3 or rng.randrange(3)==0) else 0
                    for j in range(m)] for i in range(t)]
                r=prank(B,m,q)
                if r>=m-1: continue
                count=sum(prank(B+[list(x)],m,q)==r for x in rows)
                assert count<=q**r,(q,m,B,r,count)
                checks+=1
    return checks

def pairwise_orthog():
    rng=Random(2202026);checks=0
    for q,R,s in [(3,2,1),(3,4,2),(5,2,1),(3,8,4)]:
        rows=list(product(range(q),repeat=R))
        def dot(x,y):
            return sum(x[i]*y[i^1] for i in range(R))%q
        prefixes=[[]]
        if R<=4:
            prefixes += [[x] for x in rows]
            if R==4: prefixes += [[x,y] for x in rows for y in rows if dot(x,y)==0]
        else:
            prefixes += [[tuple(int(i==2*j) for i in range(R)) for j in range(k)] for k in range(5)]
            for k in range(20):
                X=[]
                for _ in range(rng.randrange(1,6)):
                    Y=[y for y in rows if all(dot(x,y)==0 for x in X)]
                    X.append(rng.choice(Y))
                prefixes.append(X)
        for X in prefixes:
            j=rank(X,q)
            if j<s:
                span={tuple(sum(a*x[i] for a,x in zip(a0,X))%q for i in range(R))
                      for a0 in product(range(q),repeat=len(X))}
                n=sum(all(dot(x,y)==0 for x in X) for y in span)
                assert n<=q**(R-s)
            else:
                n=sum(all(dot(x,y)==0 for x in X) for y in rows)
                assert n==q**(R-j) and n<=q**(R-s)
            checks+=1
    return checks

if __name__=='__main__':
    print('PASS exact core identity and cofactor census', first_core(),flush=True)
    print('PASS conditional rank-stable pivot census', prefix_pivots(),flush=True)
    print('PASS high-rank orthogonality continuation checks',pairwise_orthog(),flush=True)
