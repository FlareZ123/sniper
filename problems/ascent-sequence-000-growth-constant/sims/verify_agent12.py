"""Supplementary checks, not a premise of the analytic growth-constant proof."""
from functools import lru_cache
from collections import Counter
from math import exp, log, expm1
import random

@lru_cache(None)
def compact(m,s,u,h):
    if not m:return 1
    out=0
    for i in range(s+u):
        r=int(i<s); a=int(i>=h)
        nxt=(s+1-2*r,u+a+r-1,i+1-r)
        assert min(nxt[:2])>=0 and 0<=nxt[2]<sum(nxt[:2])
        out+=compact(m-1,*nxt)
    return out

def literal(n):
    def go(seq,asc,occ):
        if len(seq)==n:return 1
        count=0
        for i in range(asc+2):
            if occ[i]<2:
                occ[i]+=1
                count+=go(seq+[i],asc+(i>seq[-1]),occ)
                occ[i]-=1
        return count
    occ=Counter({0:1});return go([0],0,occ)

for n in range(1,11):
    a=compact(n-1,1,1,1); b=literal(n)
    assert a==b,(n,a,b)
    print(n,a)

def g(s,u,h,p,q):
    wr=exp(-p); wf=exp(p-q)
    W=s*wr+u*wf
    return exp(-q*(min(h,s)*wr+max(h-s,0)*wf)/W)

def residual(s,u,h,p,q):
    val=0
    old=g(s,u,h,p,q)
    for i in range(s+u):
        r=int(i<s); a=int(i>=h)
        S=s+1-2*r; U=u+a+r-1; H=i+1-r
        val+=exp(p*(S-s)+q*(U-u))*g(S,U,H,p,q)/old
    phi=expm1(q)/q if q else 1
    return val-phi*(s*exp(-p)+u*exp(p-q))

rng=random.Random(321)
for p in (0,0.3,1,2,4):
    q=log((exp(2*p)+1)/2)
    errs=[]
    for N in (1,2,5,10,50,100,500,2000):
        e=0
        for _ in range(20):
            s=rng.randrange(N+1); u=N-s; h=rng.randrange(N)
            e=max(e,abs(residual(s,u,h,p,q)))
        errs.append(round(e,6))
    print('p=',p,'q=',round(q,6),'max |residual| by N:',errs)

def step(s,u,h,i):
    assert 0<=i<s+u
    r=int(i<s);a=int(i>=h)
    return s+1-2*r,u+a+r-1,i+1-r

s,u,h=1,1,1
for _ in range(40):s,u,h=step(s,u,h,s)
for _ in range(15):s,u,h=step(s,u,h,0)
s,u,h=step(s,u,h,s)
assert (s,u,h)==(27,15,27)
for j in range(1000):
    old=s,u
    i=rng.randrange(s//4);s,u,h=step(s,u,h,i)
    i=rng.randrange((s+1)//2,s);s,u,h=step(s,u,h,i)
    k=u//3
    for lo,hi in [(0,k),(k,2*k),(2*k,u)]:
        i=s+rng.randrange(lo,hi);s,u,h=step(s,u,h,i)
    assert (s,u)==(old[0]+1,old[1]+1) and h>=s
print('1000 explicit 5-step reservoir blocks PASS')
