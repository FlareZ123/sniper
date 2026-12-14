"""Literal independent/dependent two-sided zero-acting-rank checks."""
from itertools import product
from random import Random
import check_scalar_carry_chains8 as base

def vp(x,p):
    n=0
    assert x>0
    while x%p==0:x//=p;n+=1
    return n

def valuation(p,d,T,c,N,z):
    q=len(T[0]); total=0
    for a in range(p):
        for w in product(range(p),repeat=q):
            t=[sum(x*y for x,y in zip(row,w))%p for row in T]
            inactive=[(z[i]*a+sum(x*y for x,y in zip(N[i],w)))%p for i in range(d)]
            if any((c[i]*a)%p if t[i] else inactive[i] for i in range(d)):
                continue
            total+=p**sum((1<<i) for i,x in enumerate(t) if x)
    return vp(total,p)

rng=Random(8144273); seen=0; freq={}
for p in (3,5,7,11):
    for d,q,trials in ((1,1,100),(2,2,250),(3,2,200),(4,2,200),(5,3,200)):
        for j in range(trials):
            while True:
                T=[[rng.randrange(p) for _ in range(q)] for _ in range(d)]
                if base.rank(T,p,q)==q:break
            c=[rng.randrange(p) for _ in range(d)]
            N=[[rng.randrange(p) for _ in range(q)] for _ in range(d)]
            z=[rng.randrange(p) for _ in range(d)]
            if j%3==0: z=[0]*d
            if j%5==0: N=[[0]*q for _ in range(d)];z=[0]*d
            v=valuation(p,d,T,c,N,z)
            assert v<=min(3,2**d)
            freq[v]=freq.get(v,0)+1;seen+=1
    for d in (1,2,3):
        T=[[int(i==j) for j in range(d)] for i in range(d)]
        v=valuation(p,d,T,[1]*d,[[0]*d for _ in range(d)],[0]*d)
        assert v==(2 if d==1 else 3)
        seen+=1;freq[v]=freq.get(v,0)+1
print('PASS',seen,sorted(freq.items()))
