#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the two CRT residual ladders.
The asymptotic estimates in the manuscript use the prime number theorem;
these finite checks verify the constructive identities and ladder steps.
"""
from fractions import Fraction as F
from math import lcm,prod,isqrt
from collections import Counter
from itertools import islice

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def primes(P):return [p for p in range(2,P+1) if prime(p)]

def check(rep,C,B):
    assert C>=2 and rep and all(1<x<=B and c>=0 for x,c in rep.items())
    assert sum((F(c,x) for x,c in rep.items()),F(0))==1-F(1,C)
    J=sum(rep.values());assert J<B
    return J

def normalized(ps):
    n=len(ps);L=prod(ps)
    hs=[(-pow(L//p,-1,p))%p for p in ps]
    h,rem=divmod(sum(c*(L//p) for c,p in zip(hs,ps))+1,L)
    assert rem==0 and 1<=h<=n
    hs[0]+=(n-h)*ps[0]
    return n*L,Counter(dict(zip((n*p for p in ps),hs)))

def powers(m):
    out=[]
    for p in primes(m):
        q=p
        while q*p<=m:q*=p
        out.append(q)
    return out

def represent(h,qs):
    D=prod(qs);u=len(qs)
    assert h>=u*D
    cs=[(h*pow(D//q,-1,q))%q for q in qs]
    z,rem=divmod(h-sum(c*(D//q) for c,q in zip(cs,qs)),D)
    assert z>=0 and rem==0
    return [(1,z),*zip(qs,cs)]

def grouped(m,ps):
    qs=powers(m);D=prod(qs);u=len(qs);L=prod(ps)
    assert D==lcm(*range(1,m+1)) and all(p>m and prime(p) for p in ps)
    assert len(set(ps))==len(ps)
    assert u*sum((F(1,p) for p in ps),F(0))+F(len(ps),D)<=F(1,2)
    hs=[u*D+(-pow(L//p,-1,p)-u*D)%p for p in ps]
    q,rem=divmod(D*L-1-sum(h*(L//p) for h,p in zip(hs,ps)),L)
    assert rem==0 and q>=0
    hs[0]+=ps[0]*q
    rep=Counter()
    for h,p in zip(hs,ps):
        for d,c in represent(h,qs):
            if c:rep[p*d]+=c
    return D*L,rep

def chain(pool,n):
    idx=list(range(n));yield tuple(pool[i] for i in idx)
    for j in range(n-1,-1,-1):
        target=len(pool)-n+j
        while idx[j]<target:
            idx[j]+=1
            assert all(x<y for x,y in zip(idx,idx[1:]))
            yield tuple(pool[i] for i in idx)

def diagnostic():
    pp=primes(500);checks=0;last=0;B=4*20*pp[22];ell=B+10
    for n in range(1,21):
        for ps in chain(pp[:n+3],n):
            C,rep=normalized(ps);J=check(rep,C,n*max(ps));M=(ell-J)*C
            if last:assert 3*M<8*last
            last=M;checks+=1
    print('normalized ladder PASS',checks,'steps')
    m=12;pool=[p for p in pp if 250<p<=500];D=lcm(*range(1,m+1));u=len(powers(m))
    # Use the largest prefix satisfying the exact cost hypothesis.
    pool=list(islice(pool,0,20))
    assert u*sum((F(1,p) for p in pool),F(0))+F(len(pool),D)<=F(1,2)
    checks=0;B=4*m*max(pool);ell=B+10
    for n in range(1,len(pool)+1):
        last=0
        for ps in chain(pool,n):
            C,rep=grouped(m,ps);J=check(rep,C,m*max(ps));M=(ell-J)*C
            if last:assert 3*M<8*last
            last=M;checks+=1
    print('grouped CRT PASS',checks,'subset steps; pool',len(pool),'D',D)
    C,rep=grouped(m,pool);J=check(rep,C,m*max(pool))
    print('example full group residual',f'1/{C}','small terms',J,'max denominator',max(rep))

if __name__=='__main__':diagnostic()
