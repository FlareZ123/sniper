#!/usr/bin/env python3
"""Exact diagnostics for the near-cyclicity and one-extra orbit packing lemmas.
The proofs are analytic; this script checks independent arithmetic instances.
No external libraries or probabilistic tests are required.
"""
from collections import Counter
from itertools import combinations
from math import comb, isqrt
from random import Random


def primes(n):
    a = bytearray(b'\x01')*(n+1)
    a[:2] = b'\x00\x00'
    for p in range(2, isqrt(n)+1):
        if a[p]:
            a[p*p:n+1:p] = b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if a[p]]


def carry_count(r,b,p):
    carry=v=0
    while r or b or carry:
        carry = (r%p+b%p+carry)//p
        v += carry
        r//=p; b//=p
    return v


def greedy_J(r,b,p):
    a=[]; c=[]; u=r; v=b
    while u or v:
        a.append(u%p); c.append(p-1-v%p)
        u//=p; v//=p
    z=0; tight=True
    for x,y in zip(reversed(a),reversed(c)):
        if tight:
            t=min(x,y); tight=t==x
        else:
            t=y
        z=z*p+t
    return r-z


def check_carry(m,r,p,brute=False):
    b=m-r
    v=carry_count(r,b,p); J=greedy_J(r,b,p)
    if brute:
        n=comb(m,r); w=0
        while n%p==0:
            n//=p; w+=1
        assert v==w
        assert J==next(j for j in range(r+1) if comb(m-j,r-j)%p)
    if p**3>m:
        assert v<=2
        if v==2:
            a=r%p+b%p; h=r//p%p+b//p%p
            assert a>=p and h+1>=p
            if h>=p:
                assert J==(h-(p-1))*p+a-(p-1)
            if J<=2*(p-1):
                assert h<=p and m%(p*p)<2*p
                return True
    return False


def carry_diagnostics():
    count=bad=0; ps=primes(150)
    for m in range(2,151):
        qs=[p for p in ps if p<=m and p**3>m]
        for r in range(1,m//2+1):
            for p in qs:
                bad+=check_carry(m,r,p,True); count+=1
        ks=[m//(p*p) for p in qs if p*p<=m and m%(p*p)<2*p]
        assert len(ks)==len(set(ks)) and all(k>=1 and k**3<m for k in ks)
    rng=Random(350812); ps=primes(10000); sampled=0
    for _ in range(100000):
        p=rng.choice(ps)
        m=rng.randrange(2,min(p**3,10**9)) if p>2 else rng.randrange(2,8)
        r=rng.randrange(1,m)
        check_carry(m,r,p); sampled+=1
    print('carry triples',count,'possible elementary cases',bad,'random',sampled)


def through_index_diagnostics():
    count=0
    for p in primes(19):
        if p==2: continue
        for c in sorted({1,2,3,4,5,p,p+1}):
            m=c*p+1; bits=m+1; mod=(1<<(bits*p))-1
            def rot(a,x):
                return (a<<(bits*x))%mod
            F=[1]+[0]*m; seen=0
            for x in [0]+list(range(p))*c:
                seen+=1
                for j in range(seen,0,-1):
                    F[j]+=rot(F[j-1],x)
            allones=mod//((1<<bits)-1)
            for r in range(1,m):
                b,s=divmod(r,p)
                if 1<s<p:
                    assert F[r]==(comb(m,r)//p)*allones
            for x in range(p):
                E=1
                for r in range(1,m):
                    b,s=divmod(r,p)
                    if 1<s<p:
                        C=comb(m-1,r-1)
                        assert C%p==0
                        lam=comb(c-1,b)*(-1)**(r-1+b)
                        expected=(C//p)*allones+lam*((1<<(bits*((s*x)%p)))-(1<<(bits*(((s-1)*x)%p))))
                        assert rot(E,x)==expected,(p,c,r,x)
                        count+=1
                    E=F[r]-rot(E,x)
                    assert E>=0
    print('literal packed incidence rows',count)


def orbit_diagnostics():
    count=0
    for p in primes(17):
        if p==2: continue
        for a in range(2,p):
            orbit={}; t=0
            for x in range(1,p):
                if x in orbit: continue
                y=x; d=0
                while y not in orbit:
                    orbit[y]=t; d+=1; y=y*a%p
                assert y==x; t+=1
            assert d*t==p-1
            for k in range((p-1)//2+1):
                freq=Counter()
                for X in combinations(range(1,p),k):
                    sig=[0]*t
                    for x in X: sig[orbit[x]]+=1
                    freq[tuple(sig)]+=1
                v,w=divmod(k,t)
                expected=comb(d,v)**(t-w)*comb(d,v+1)**w
                assert max(freq.values())==expected and expected>=2**k
                count+=1
    print('literal orbit maximizations',count)


if __name__=='__main__':
    carry_diagnostics(); through_index_diagnostics(); orbit_diagnostics()
    print('PASS')
