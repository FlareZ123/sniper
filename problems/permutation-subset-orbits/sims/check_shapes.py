from bisect import bisect_right
from collections import Counter
from functools import lru_cache
from math import gcd, sqrt, pi, asin
import random

@lru_cache(None)
def partitions(n,lo=1):
    if n==0:return ((),)
    return tuple((d,)+p for d in range(lo,n+1) for p in partitions(n-d,d))

def power(lam,m):
    return sorted((l//gcd(l,m) for l in lam for _ in range(gcd(l,m))),reverse=True)

def phi(n):return sum(gcd(a,n)==1 for a in range(1,n+1))
def divisors(n):return [d for d in range(1,n+1) if n%d==0]

count=0
for n in range(1,21):
    for lam0 in partitions(n):
        lam=tuple(reversed(lam0)); ell=len(lam)
        X={l-i:i for i,l in enumerate(lam,1)}
        X.update({-i:i for i in range(ell+1,ell+15)})
        for m in (2,3,4,5):
            for b in (-ell,-ell//2,0):
                B=7
                eta=[int(b+s in X) for s in range(1,B+1)]
                rel=[(b+s+X[b+s]-(s-sum(eta[:s])))%m for s in range(1,B+1) if eta[s-1]]
                assert len(set(rel))<=1
                count+=1
            tr=power(lam,m)
            for y in range(1,n+1):
                direct=sum(l>=y for l in tr)
                pred=sum(d*sum(l>=d*y and gcd(l,m)==d for l in lam) for d in divisors(m))
                assert direct==pred
                count+=1
print('exact finite phase and transformation checks',count)

def pl_shape(n,rng):
    p=list(range(n));rng.shuffle(p);rows=[]
    for a in p:
        for row in rows:
            j=bisect_right(row,a)
            if j==len(row):
                row.append(a);break
            row[j],a=a,row[j]
        else: rows.append([a])
    return [len(row) for row in rows]

def ypl(x):
    if x<=0:return 2.0
    if x>=2:return 0.0
    lo,hi=-2.,2.
    for _ in range(60):
        u=(lo+hi)/2
        om=2/pi*(u*asin(u/2)+sqrt(max(0,4-u*u)))
        if (om+u)/2<x:lo=u
        else:hi=u
    u=(lo+hi)/2
    om=2/pi*(u*asin(u/2)+sqrt(max(0,4-u*u)))
    return (om-u)/2

xs=[i/20 for i in range(41)]
ms=[2,3,4,5]
curves={m:[sum(d*phi(m//d)/m*ypl(d*x) for d in divisors(m)) for x in xs] for m in ms}
rng=random.Random(16120601)
for n,reps in [(500,24),(2000,16),(8000,8),(32000,4)]:
    norms=[];power_err=[]
    for _ in range(reps):
        lam=pl_shape(n,rng);s=sqrt(n)
        assert sum(lam)==n
        e=0.;p=0.
        for m in ms:
            for x in xs:
                c=Counter(l%m for l in lam if l>=x*s);total=sum(c.values())
                e=max(e,max(abs(c[r]-total/m)/s for r in range(m)))
            tr=power(lam,m)
            assert sum(tr)==n
            p=max(p,max(abs(sum(l>=x*s for l in tr)/s-y) for x,y in zip(xs,curves[m])))
        norms.append(e);power_err.append(p)
    print(n,reps,'mean max residue error',sum(norms)/reps,'mean max power curve error',sum(power_err)/reps)
