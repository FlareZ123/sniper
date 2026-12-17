#!/usr/bin/env python3
"""Exact finite regression for prime repair before coefficient-prefix descent."""
from math import comb,gcd
from random import Random

def mul(a,b,limit):
    c=[0]*min(len(a)+len(b)-1,limit+1)
    for i,x in enumerate(a):
        if i>=len(c): break
        for j,y in enumerate(b[:len(c)-i]):
            c[i+j]+=x*y
    return c

def content(ds,s):
    h=[2,1][:s+1]
    for d in ds: h=mul(h,[comb(d,j+1) for j in range(min(d,s+1))],s)
    m=0
    for a in h: m=gcd(m,a)
    return m

def vp(n,p):
    a=0
    while n%p==0: n//=p; a+=1
    return a

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0: n//=p
        p+=1
    if n>1: yield n

def check(ds,s,rng):
    D=max(2,*ds); k=max(len(ds),s)
    M=content(ds,s-1); m=content(ds,s)
    stages=repairs=0
    # Test full and randomly reduced incoming modulus.
    L=M
    for variant in range(2):
        if variant:
            L=M
            for p in prime_factors(M):
                L//=p**rng.randint(0,vp(L,p))
        for p in list(prime_factors(L)):
            if p==2 or vp(L,p)<=vp(m,p)+vp(s,p): continue
            good=None
            for i,d in enumerate(ds):
                if d%p: continue
                new=ds.copy(); new[i]=d//p**vp(d,p)
                c=content(new,s-1)
                if vp(c,p)<=vp(m,p)+vp(s,p):
                    good=i; break
            assert good is not None,(ds,s,p,M,m,L)
            repairs+=1
            prev=M; new=ds.copy()
            while new[good]%p==0:
                new[good]//=p
                c=content(new,s-1)
                assert prev%c==0,(ds,s,p,prev,c)
                q=prev//c
                assert q==p**vp(q,p)
                assert q<=D**2*(k+2)**2
                assert prev%L==0
                nxt=gcd(L,c)
                assert q%(L//nxt)==0
                L=nxt; prev=c; stages+=1
            assert vp(L,p)<=vp(m,p)+vp(s,p)
        q=L//gcd(L,m)
        pow2=1
        while 2*pow2<=D: pow2*=2
        assert (pow2*s)%q==0,(ds,s,M,m,L,q)
        assert q<=D*s
    return repairs,stages

def main():
    rng=Random(127151215)
    cases=repairs=stages=0
    for D in (6,12,24,40,60):
        for _ in range(100):
            ds=[rng.randint(1,D) for _ in range(rng.randint(2,18))]
            for s in (1,2,3,4,6,8,12,rng.randint(1,30)):
                a,b=check(ds,s,rng); repairs+=a; stages+=b; cases+=1
    for d in (3,5,7,9,15,21,25,27,45,63,75,81):
        for t in (2,4,8):
            for s in range(1,25):
                a,b=check([d]*t,s,rng); repairs+=a; stages+=b; cases+=1
    print(f"PASS: {cases} cases, {repairs} prime repairs, {stages} single-prime stages")
    assert cases>=4500 and repairs>0 and stages>=repairs

if __name__=="__main__":
    main()
