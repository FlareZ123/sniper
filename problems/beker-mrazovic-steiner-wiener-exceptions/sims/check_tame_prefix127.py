#!/usr/bin/env python3
"""Exact finite checks for tame prefix drops and two-factor scaling."""
from math import comb, gcd
from random import Random

def mul(a,b,limit=None):
    n=len(a)+len(b)-1
    if limit is not None: n=min(n,limit+1)
    c=[0]*n
    for i,x in enumerate(a):
        if not x or i>=n: continue
        for j,y in enumerate(b[:n-i]):
            if y: c[i+j]+=x*y
    return c

def primes(D):
    return [p for p in range(2,D+1) if all(p%d for d in range(2,int(p**.5)+1))]

def vp(n,p):
    a=0
    while n%p==0: n//=p; a+=1
    return a

def floorlog(D,p):
    a=0
    while D>=p: D//=p; a+=1
    return a

def check(ds,limit):
    D=max(2,*ds)
    h=[2,1]
    for d in ds: h=mul(h,[comb(d,j+1) for j in range(d)],limit)
    h+= [0]*(limit+1-len(h))
    m=h[0]; drops=0
    for s in range(1,limit+1):
        mnew=gcd(m,h[s])
        q=m//mnew
        if q>1:
            drops+=1
            rest=q
            for p in primes(D):
                if rest%p: continue
                a=vp(rest,p)
                assert s%(p-1)==0,(ds,s,p,q)
                assert a<=floorlog(D,p)+vp(s,p),(ds,s,p,q,a)
                rest//=p**a
            assert rest==1,(ds,s,q,rest)
        m=mnew
    return limit,drops

def delta(d):
    return [-1]+[0]*(d-1)+[1]

def norm(p):
    return sum(map(abs,p))

def divide(p,d):
    q=[]
    for j in range(len(p)-d):
        q.append((q[j-d] if j>=d else 0)-p[j])
    assert mul(q,delta(d))==p
    assert norm(q)<=len(p)*norm(p)
    return q

def check_scale(ds):
    p=[1]
    for d in ds: p=mul(p,delta(d))
    q=divide(divide(p,ds[0]),ds[1])
    W=4*len(p)**2*norm(p)
    scales=[1,1]
    for j in range(11):
        z=mul(mul(q,delta(ds[0]*scales[0])),delta(ds[1]*scales[1]))
        assert norm(z)<=W
        assert scales[0]*scales[1]==2**j
        assert max(scales)**2<=4*2**j
        scales[j%2]*=2
    return 11

def main():
    rng=Random(1271512)
    checks=drops=scales=0
    for D in range(2,31):
        for d in range(1,D+1):
            for e in (1,2,3,7):
                x,y=check([d]*e,40)
                checks+=x; drops+=y
    for D in (12,24,40,60,90):
        for _ in range(100):
            ds=[rng.randint(1,D) for _ in range(rng.randint(2,22))]
            x,y=check(ds,100)
            checks+=x; drops+=y
    for _ in range(100):
        ds=[rng.randint(1,20) for _ in range(rng.randint(2,14))]
        scales+=check_scale(ds)
    print(f"PASS: {checks} prefix extensions, {drops} nontrivial drops, {scales} two-factor scaling states")
    assert checks>=100000 and drops>0 and scales==1100

if __name__=="__main__":
    main()
