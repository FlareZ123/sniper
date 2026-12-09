#!/usr/bin/env python3
"""Exact replay of arbitrary-degree signed insertions and chain sign transfer."""
from pathlib import Path
# Reuse recurrence, rational arithmetic, and exact Bareiss elimination.
exec(Path(__file__).with_name('reversed-mixed-chain-agent28.py').read_text().split('count=0\nfor n in range(2,8)')[0])
from itertools import combinations
from fractions import Fraction as F

@lru_cache(None)
def grecip(n,a,q):
    if a<0 or a>n:return F(0)
    return F(QG(n,a,q),q**(a*(n-a)))

@lru_cache(None)
def Phi(n,l,j,q):
    k=n-l
    ans=F(0)
    for h in range((l-1)//2+1):
        a=j-l+1+h
        if 0<=a<=k:
            ans+=(-1)**h*F(1,q**(h*(h+2+2*a)))*grecip(k,a,q*q)*grecip(l,2*h+1,q)
    return ans

@lru_cache(None)
def phi(t,j,q):return q**(j*(2*t-1-2*j))*O(j+1,q)*O(t-j,q)

@lru_cache(None)
def gbar(n,l,q):
    k=n-l
    return q**(k*(k-1)+l*(l-1)//2)*Dv(k,q)*intprod(QI(i,q) for i in range(1,l+1))

def fdet(M):
    if not M:return F(1)
    return sum((-1)**i*M[0][i]*fdet([r[:i]+r[i+1:] for r in M[1:]]) for i in range(len(M)))

def chain_formula(marks,t,q):
    n0=min(n for n,l in marks);s=len(marks)
    J=tuple(sorted(list(marks)+[(n,0) for n in range(n0,t+1)]))
    U=tuple(range(n0,t+s+1))
    lhs=idet(U,J,q)*intprod(gbar(n,l,q) for n,l in marks)
    ans=F(0)
    for jj in combinations(range(max(n for n,l in marks)),s):
        d=fdet([[Phi(n,l,j,q) for j in jj] for n,l in marks])
        if not d:continue
        ans+=d*intprod(phi(t,j,q) for j in jj)*intprod(diff(a,b,q) for a,b in combinations(jj,2))
    ans*=q**sum((n-l)*(n-l-1)+t-1 for n,l in marks)
    assert lhs==ans,(marks,t,q,lhs,ans)
    return idet(U,J,q)

count=0
for n in range(1,10):
    for l in range(1,n+1):
        for d in (0,1,3):
            for q in (1,2,3):
                chain_formula(((n,l),),n+d,q);count+=1
print('single mark general signed moment identities:',count)

rng=random.Random(7362548218);count=0
for _ in range(120):
    nn=tuple(sorted(rng.sample(range(1,9),rng.choice((2,3,4)))))
    marks=tuple((n,rng.randint(1,n)) for n in nn)
    t=nn[-1]+rng.randint(0,3)
    for q in (1,2):chain_formula(marks,t,q);count+=1
print('arbitrary-degree multiple-mark complete-chain identities:',count)

# Exact rational sign changes, no numerical root calculations.
count=0
for n in range(1,19):
    for l in range(1,n+1):
        for q in (1,2,3,5):
            c=[Phi(n,l,j,q) for j in range(n)]
            c=[x for x in c if x]
            assert c[-1]>0 and c[0]*(-1)**((l-1)//2)>0
            assert sum(a*b<0 for a,b in zip(c,c[1:]))==(l-1)//2,(n,l,q,c)
            count+=1
print('signed insertion coefficient variation checks:',count)

# Closed ordinary Vandermonde identity at q=1 and full-rank sign transfer.
def full_at_one(l,d):
    return F(sum((-1)**h*comb(l,2*h+1)*O(l-h,1)*O(d+1+h,1) for h in range((l-1)//2+1)),factorial(l))
count=0
for n in range(1,18):
    for l in range(1,n+1):
        for d in range(0,9):
            t=n+d
            J=tuple(sorted([(n,l)]+[(s,0) for s in range(n,t+1)]))
            U=tuple(range(n,t+2))
            expect=comb(t+1,n-l)*full_at_one(l,d)
            assert idet(U,J,1)==expect,(n,l,d)
            count+=1
print('ordinary sign-transfer identities:',count)
for d in range(0,36):
    assert full_at_one(3,d)==(6-d)*O(d+1,1)
    assert full_at_one(4,d)==5*(2-d)*O(d+1,1)
    assert full_at_one(5,d)==F((d-1)*(d-30)*O(d+1,1),2)
for l in range(3,81):
    assert full_at_one(l,1)==F(l*(l+1)*(l+2)*(5-l),8)
    d={3:7,4:3,5:2}.get(l,1)
    assert full_at_one(l,d)<0 and all(full_at_one(l,a)>=0 for a in range(d))
print('closed sign and sharp threshold identities:',108+78)
