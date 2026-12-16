#!/usr/bin/env python3
"""Exact certificate for gaps 4..22; no third-party packages.
Usage: python3 near_dense93.py [path/to/near_dense93_primes.json]
The analytic reduction and stabilization are in near-dense-fixed-gap-agent93.md.
"""
from functools import lru_cache, reduce
from math import comb, factorial, gcd, prod, isqrt
from pathlib import Path
import json, sys

@lru_cache(None)
def stir(n, k):
    if n == 0: return int(k == 0)
    if k < 1 or k > n: return 0
    return stir(n-1,k-1)+k*stir(n-1,k)

@lru_cache(None)
def weights(x):
    return tuple((u, (-1)**(u-1)*factorial(u-1)*stir(x,u))
                 for u in range(1,x+1))

def Z(x,j,mod=None):
    if mod is None:
        return sum(a*u**(x+j) for u,a in weights(x))
    return sum(a*pow(u,x+j,mod) for u,a in weights(x))%mod

def C(r):
    return abs(sum(comb(r,x)**2*Z(x,1)*Z(r-x,1) for x in range(1,r)))

def A(r,j,mod):
    m=j+r
    return sum(comb(m,x)*comb(m,r-x)*Z(x,j,mod)*Z(r-x,j,mod)
               for x in range(1,r))%mod

def limit(r,p,s):
    mod=p**s; j=p**(s-1)
    def E(x):
        return sum(a*pow(u,x+j,mod) for u,a in weights(x) if u%p)%mod
    return sum(comb(r,x)**2*E(x)*E(r-x) for x in range(1,r))%mod

def vp(a,p):
    if a==0: return float('inf')
    v=0
    while a%p==0: a//=p; v+=1
    return v

@lru_cache(None)
def balanced(z):
    # Coefficients of the sum over connected balanced-block partitions.
    if z==0: return (1,)
    ans=[0]*(z+1)
    for t in range(1,z+1):
        # c(t,t)=(-1)^t Z(t,0); always negative for t>=1.
        a=comb(z-1,t-1)*comb(z,t)*(-1)**t*Z(t,0)
        for i,b in enumerate(balanced(z-t)): ans[i+1]+=a*b
    return tuple(ans)

def poly(r,j):
    m=j+r; ans=[0]*(r-1)
    for x in range(1,r):
        for y in range(1,r-x+1):
            z=r-x-y
            # Distinct signed imbalanced blocks; independent choices on shores.
            a=comb(m,x)*comb(m-x,z)*comb(m,y)*comb(m-y,z)*abs(Z(x,j)*Z(y,j))
            for i,b in enumerate(balanced(z)): ans[i]+=a*b
    return tuple(ans)

def small_primes(r):
    return {n for n in range(2,r+1) if all(n%d for d in range(2,1+isqrt(n)))}


def main(path):
    data=json.loads(Path(path).read_text()); fs={int(r):{int(p):e for p,e in f.items()} for r,f in data['factorizations'].items()}
    cert={int(p):v for p,v in data['certificates'].items()}
    @lru_cache(None)
    def prime(p):
        if p==2: return True
        assert p>2 and p%2==1 and p in cert
        triples=cert[p]
        assert len({q for q,e,a in triples})==len(triples)
        assert all(isinstance(e,int) and e>0 and 1<a<p and 2<=q<p for q,e,a in triples)
        assert prod(q**e for q,e,a in triples)==p-1
        for q,e,a in triples:
            assert prime(q)
            assert pow(a,p-1,p)==1
            assert gcd(pow(a,(p-1)//q,p)-1,p)==1
        # Any prime divisor ell of p is 1 mod every q^e dividing p-1:
        # the order of the corresponding a mod ell has full q-part q^e.
        # Hence ell>=p, proving p prime. No probabilistic primality test.
        return True
    assert set(fs)==set(range(4,23))
    failures=set(); checks=0; tails=0
    for r,f in sorted(fs.items()):
        assert prod(p**e for p,e in f.items())==C(r)
        assert all(e>0 and prime(p) for p,e in f.items())
        for p in sorted(set(f)|small_primes(r)):
            # p<=r uses the same exact tail test; any other prime is a unit
            # by the mod-p constant criterion unless present in f.
            s=next(s for s in range(1,11) if limit(r,p,s)!=0)
            L=0; t=1
            while t*p<=r: t*=p; L+=1
            K=s+L
            assert K>=1 and 2*K>=s
            tails+=1
            for k in range(1,K):
                j=p**k
                if j<r-1: continue
                checks+=1
                if A(r,j,p**(2*k))==0: failures.add((r,p,k))
    expected={(4,2,2),(5,5,1),(5,7,1),(7,7,1),(7,11,1),(10,11,1),(11,11,1),(13,13,1),(17,17,1),(19,19,1)}
    assert failures==expected
    rootless={(5,7,1):2,(7,11,1):7,(10,11,1):2}
    for r,p,k in sorted(failures):
        a=poly(r,p**k)
        assert a[0]==(-1)**r*sum(comb(p**k+r,x)*comb(p**k+r,r-x)*Z(x,p**k)*Z(r-x,p**k) for x in range(1,r))
        if (r,p,k) in rootless:
            g=reduce(gcd,a); b=[v//g for v in a]; ell=rootless[r,p,k]
            assert all(sum(c*pow(t,i,ell) for i,c in enumerate(b))%ell!=0 for t in range(ell))
        else:
            assert all(vp(a[0],p)<vp(v,p)+2*k*i for i,v in enumerate(a) if i)
    print(f'PASS gaps 4..22, {len(cert)} recursive prime certificates, {tails} stabilized prime tails, {checks} finite exponent checks, {len(failures)} exact full-polynomial exceptions')

if __name__=='__main__':
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('near_dense93_primes.json'))
