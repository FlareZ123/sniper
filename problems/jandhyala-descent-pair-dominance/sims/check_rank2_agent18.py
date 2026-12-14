#!/usr/bin/env python3
"""Independent exact two-run witness check and weighted moment recurrence.
Finite checks are diagnostics; the proof is analytic for all n.
"""
from collections import Counter
from fractions import Fraction
from decimal import Decimal, localcontext
from itertools import product

def comps(n):
    if n == 0:
        yield ()
    else:
        for mask in range(1 << (n - 1)):
            a = []
            prev = 0
            for i in range(1, n):
                if mask >> (i - 1) & 1:
                    a.append(i - prev)
                    prev = i
            a.append(n - prev)
            yield tuple(a)

def K(m):
    return Fraction(1) if m == 0 else Fraction(m*m+9*m+14,16)

def explicit_gap_weight(m):
    return sum(Fraction(1,2**sum(g>0 for g in (a,b,m-a-b))) for a in range(m+1) for b in range(m-a+1))

def witness_formula(n,B):
    w = len(B); s = B.count(1); L = 2*w-s; q = n-L
    return sum((s-j+1)*Fraction(2,2**(L+j))*K(q-j) for j in range(1,min(s,q)+1))

def Y(A,B):
    w = len(B); L = sum(min(2,b) for b in B)
    return sum(u<=w and v<=w and u+v>L for i,u in enumerate(A) for v in A[i+1:])

def violation(A,B):
    x=sorted(A,reverse=True)
    return any(sum(x[:r]) > sum(min(r,b) for b in B) for r in range(1,len(x)+1))

for m in range(65):
    assert K(m)==explicit_gap_weight(m),m
print('gap sum: 65 exact cases PASS')
for n in range(1,11):
    C=list(comps(n)); denom=2**(n-1)
    # Group by unordered B parts; Y depends only on w and singleton count.
    types=Counter((len(B),B.count(1)) for B in C)
    for (w,s),mult in types.items():
        L=2*w-s; q=n-L
        actual=sum(sum(u<=w and v<=w and u+v>L for i,u in enumerate(A) for v in A[i+1:]) for A in C)
        formula=sum((s-j+1)*Fraction(2,2**(L+j))*K(q-j) for j in range(1,min(s,q)+1))
        assert Fraction(actual,denom)==formula,(n,w,s)
    # Independently check all cross-dominance cases through n=9.
    if n<=9:
        for A,B in product(C,repeat=2):
            v=violation(A,B)
            assert v==violation(B,A)
            assert not v or len(A)+len(B)<=n
            Lb=sum(min(2,b) for b in B)
            if len(A)>=2 and sum(sorted(A,reverse=True)[:2])>Lb:
                assert max(A)>len(B) or Y(A,B)>0
    print(f'n={n}: exact two-run formula PASS; {len(types)} types')

# Compute all scaled weighted moments of singleton count s and excess q,
# for exponents a<=1,b<=2.  Each composition's integer weight is 2^(n-L).
# Recurrence by appending a final part. Binomial expansion of updated q.
from math import comb
N=300
M={(a,b):[0]*(N+1) for a in range(2) for b in range(3)}
M[0,0][0]=1
for n in range(1,N+1):
    for p in range(1,n+1):
        ds=int(p==1); dq=max(0,p-2); wt=1<<dq
        for a,b in M:
            M[a,b][n] += wt*sum(comb(a,i)*comb(b,j)*ds**(a-i)*dq**(b-j)*M[i,j][n-p] for i in range(a+1) for j in range(b+1))
    if n<=12:
        for a,b in M:
            direct=sum((1<<(n-sum(min(2,p) for p in B)))*B.count(1)**a*sum(max(0,p-2) for p in B)**b for B in comps(n))
            assert direct==M[a,b][n]
print('weighted moment recurrence: exhaustive n<=12 PASS')
with localcontext() as ctx:
    ctx.prec=50
    root=Decimal(5).sqrt(); rho=(3+root)/8; constant=(36-16*root)/25
    print('rho =',rho, 'second coefficient =',constant)
    for n in (20,40,80,160,300):
        # Four rank-2 witnesses; leading term M / (2^(2n-1) * 2).
        predicted=Decimal(M[1,2][n])/(Decimal(4)**n)
        norm=predicted/(Decimal(n)**3*rho**n)
        print(n, 'scaled leading-moment ratio=',norm)
