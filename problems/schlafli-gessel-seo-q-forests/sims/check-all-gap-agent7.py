#!/usr/bin/env python3
"""Exact supplementary replay of the deletion-map lemma and all-gap curvature."""
from itertools import combinations
from sympy.polys.rings import ring
from sympy import ZZ

R,x,a,b,r,T=ring('x,a,b,r,T', ZZ)
q=1+r
def F(n,i):
    return q**i*x+a*sum(q**j for j in range(i))+b*sum(q**j for j in range(i,n))
def positive(v):
    assert all(c>=0 for c in v.values()), v

def product(seq):
    out=R.one
    for p in seq: out*=p
    return out

local=lemma=deletion=unit=gap=0
for N in range(1,8):
    G=[F(N+1,j) for j in range(1,N+1)]
    Z=[F(N,i) for i in range(1,N)]
    for i,z in enumerate(Z,1):
        g,h=G[i-1:i+1]
        v=g-b*q**i
        positive(v)
        positive(q*z-v)
        assert h-a==q*z
        positive(g*h-(N-i)*b*q**i*h-i*a*g)
        local+=1
    positive(product(Z)*product(g+q*T for g in G)
             -product(G)*product(z+T for z in Z))
    lemma+=1
    for k in range(N):
        counts={S:0 for S in combinations(range(1,N+1),k)}
        for S in combinations(range(1,N),k):
            for h in range(1,N+1):
                I=tuple(i+int(i>=h) for i in S)
                counts[I]+=1
        assert all(c==N-k for c in counts.values())
        deletion+=1

P=[R.one]+[x*product(F(n,i) for i in range(1,n)) for n in range(1,9)]
for n in range(1,8):
    for m in range(n,8):
        positive(P[n-1]*P[m+1]-q**(m-n+1)*P[n]*P[m])
        unit+=1
for u in range(7):
    for s in range(1,9-u):
        for t in range(s,9-u-s):
            positive(P[u]*P[u+s+t]-q**(s*t)*P[u+s]*P[u+t])
            gap+=1
print(f'PASS local={local}, shifted-product={lemma}, deletion-multiplicity={deletion}, unit={unit}, arbitrary-gap={gap}')

# Full y companion, exact sparse polynomials.
R,x,y,a,b,r,T=ring('x,y,a,b,r,T',ZZ)
q=1+r
def F(n,i):
    return q**i*x+y+a*sum(q**j for j in range(i))+b*sum(q**j for j in range(i,n))
for N in range(1,6):
    G=[F(N+1,j) for j in range(1,N+1)]
    Z=[F(N,i) for i in range(1,N)]
    for i,z in enumerate(Z,1):
        g,h=G[i-1:i+1]
        positive(q*z-(g-b*q**i))
        positive(q*z-(h-a))
        positive(g*h-(N-i)*b*q**i*h-i*a*g)
    positive(product(Z)*product(g+q*T for g in G)
             -product(G)*product(z+T for z in Z))
P=[R.one]+[x*product(F(n,i) for i in range(1,n)) for n in range(1,7)]
count=0
for n in range(1,6):
    for m in range(n,6):
        positive(P[n-1]*P[m+1]-P[n]*P[m])
        count+=1
print('PASS y-companion: 5 product lemmas and',count,'unit transfers')
