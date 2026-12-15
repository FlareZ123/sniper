#!/usr/bin/env python3
"""Exact scalar and small arithmetic diagnostics for Agent27's k=5 bridge.
No finite computation here asserts eventual periodicity.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from math import gcd, isqrt, lcm, prod

Q = (3, 7, 31, 47)
E = (31, 5, 41)

def subsets(xs):
    return (s for k in range(len(xs)+1) for s in combinations(xs,k))

def signature(factors, base=1):
    out = [0]*32
    for s in subsets(factors):
        out[base*prod(s)%32] += (-1)**len(s)
    return out

def chi(a):
    return 1 if a%4==1 else -1

def even_terms():
    return [(2**v*prod(s), c) for v, xs, c in
            [(1,E,-1),(2,E[:2],1),(3,E[:1],1),(4,(),1),(5,(),1)]
            for s in subsets(xs)]

def signatures():
    for a in range(1,32,2):
        want = [chi(a)*chi(r) if r%2 else 0 for r in range(32)]
        for q in (Q,(3,15,135,1215)):
            assert signature(q,a)==want
        strip = [0]*32
        for i in range(8):
            for b in (0,1): strip[a*3**i*5**b%32] += (-1)**i
        assert strip == want
        ev=[0]*32
        for n,c in even_terms(): ev[a*n%32]+=c
        assert ev==[0 if r%2 else (-1 if r%4 else 1) for r in range(32)]
    # Full norm is the exact universal annihilator; enumerate all multisets
    # of at most four residues and confirm the sharp nonzero patterns.
    checked=extra=0
    classes=({31},{3,11,19,27},{7,23},{15})
    for k in range(1,5):
        for q in combinations_with_replacement(range(1,32,2),k):
            v=signature(q);v=[x%4 for x in v]
            c=v[1]
            got=any(v) and all(v[r]==(c*chi(r)%4 if r%2 else 0) for r in range(32))
            expect=k==4 and all(sum(x in cl for x in q)==1 for cl in classes)
            assert got==expect,(q,v)
            if got: assert c==1;extra+=1
            checked+=1
    assert extra==8
    print('signatures: 64 full signatures,',checked,'multisets,',extra,'sharp four-factor patterns')

@lru_cache(None)
def factors(n):
    out={};p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            out[p]=e
        p=3 if p==2 else p+2
    if n>1:out[n]=1
    return out

@lru_cache(None)
def divisors(n):
    ds=[1]
    for p,e in factors(n).items():ds=[d*p**j for d in ds for j in range(e+1)]
    return ds

def mobius(n):
    fs=factors(n)
    return 0 if any(e>1 for e in fs.values()) else (-1)**len(fs)

def H(n):
    # Deterministic arbitrary integer sequence, not a purported norm count.
    return ((n*n+13*n+7) ^ (n//7+101*n))%37-18

@lru_cache(None)
def G(n):
    ps=tuple(factors(n))
    return sum((-1)**len(s)*H(n//prod(s)) for s in subsets(ps))

def v(n,p):
    e=0
    while n%p==0:n//=p;e+=1
    return e

@lru_cache(None)
def B(j,I,t):
    return sum(G(2**j*d) for d in divisors(t*prod(I))
               if all(v(d,p)==v(t,p)+1 for p in I))

def scalar_checks():
    for a in range(1,13):
        left=sum((-1)**i*(H(3**(a+i))+H(5*3**(a+i))) for i in range(8))
        right=-sum(2*G(3**(a+2*j+1))+G(5*3**(a+2*j+1)) for j in range(4))
        assert left==right
    for t in (1,3,5,7,9,15,31,45,63,93,105,155,217,341,3*5*31,3*7*31*47):
        assert H(t)==sum(G(d) for d in divisors(t))
        left=sum((-1)**len(s)*H(t*prod(s)) for s in subsets(Q))
        assert left==B(0,Q,t)
        left=sum(c*H(t*n) for n,c in even_terms())
        right=2*B(4,(),t)+B(5,(),t)
        right+=sum(B(j,E[:1],t) for j in range(4))
        right+=2*sum(B(j,(p,),t) for j in range(3) for p in E[:2])
        right+=sum(B(j,E[:2],t) for j in range(3))
        right-=2*sum(B(j,I,t) for j in range(2) for I in combinations(E,2))
        right-=sum(B(j,E,t) for j in range(2))
        assert (left-right)%4==0,(t,left,right)
    print('scalar: 12 exact strip identities, 16 odd rectangles and even slice identities')

# Independent small norm enumeration. Remainder factorization is literal.
def primes_upto(n):
    sieve=bytearray(b'\x01')*(n+1);sieve[:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if sieve[p]:sieve[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if sieve[p]]

PRIMES=primes_upto(isqrt(2**29))

def factor_norm(n):
    out={}
    for p in PRIMES:
        if p*p>n:break
        if n%p:continue
        e=0
        while n%p==0:n//=p;e+=1
        out[p]=e
    if n>1:out[n]=1
    return out

@lru_cache(None)
def norms(t):
    N=2**(t+2);fs={};S=0
    for u in range(1,isqrt(N-1)+1,2):
        f=factor_norm(N-u*u)
        assert all(p%8 in (1,7) for p in f)
        D=prod(p for p,e in f.items() if e%2)
        V=prod(p**(e//2) for p,e in f.items())
        assert D%8==7 and u*u+D*V*V==N and D not in fs
        fs[D]=(V,f);S+=prod(e+1 for e in f.values())
    assert S%4==2
    return S,fs

def rank_check(t):
    ds=sorted(divisors(t));S,top=norms(t);total=terms=0
    direct=sum(mobius(t//e)*norms(e)[0] for e in ds)
    for D,(V,f) in top.items():
        ram=tuple(p for p,e in f.items() if e%2)
        if len(ram)>=4:continue
        h=next(e for e in ds if D in norms(e)[1])
        Vh=norms(h)[1][D][0]
        e0=prod(1+v(Vh,p) for p in ram)
        ranks={}
        for p in f:
            if p in ram:continue
            j=next(e for e in ds if D in norms(e)[1] and norms(e)[1][D][0]%p==0)
            assert j%h==0
            ranks[p]=(j//h,v(norms(j)[1][D][0],p))
        for k in range(4-len(ram)):
            for J in combinations(ranks,k):
                L=h*lcm(*(ranks[p][0] for p in J))
                if L==t:
                    total+=2**(len(ram)+k)*e0*prod(ranks[p][1] for p in J);terms+=1
    assert (total-direct)%16==0,(t,total,direct)
    print('inert rank',t,'families',len(top),'retained terms',terms,'transform mod16',direct%16)

if __name__=='__main__':
    signatures();scalar_checks()
    for t in (3,5,9,15,25,27):rank_check(t)
    print('PASS: finite diagnostics only; no infinite-tail inference')
