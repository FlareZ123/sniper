#!/usr/bin/env python3
"""Exact arithmetic for Agent52's parity and prime-adic detection criteria.
No external packages. Run python3 complete_bipartite_agent52.py.
"""
from functools import lru_cache
from math import comb, factorial

@lru_cache(None)
def cutoff(p, r):
    n = v = 0
    while v < r:
        n += 1
        t = n
        while t % p == 0:
            v += 1
            t //= p
    return n

def coefficient(s, j, p, r):
    """[z] P_{K_{s,s+j}}(z) modulo p^r, via finite differences."""
    M = p**r
    assert s >= 1 and s+j >= r
    U = min(s, cutoff(p, r))
    f = [pow(v, s, M) for v in range(U+1)]
    result = 0
    for u in range(1, U+1):
        f = [(b-a) % M for a,b in zip(f, f[1:])]
        if u % p:
            result = (result + (-1)**(u-1)*f[0]*pow(u,-1,M)*pow(-u,s+j,M)) % M
    return result

def literal_coefficient(a,b):
    S = [1]+[0]*a
    for _ in range(a):
        S = [0]+[u*S[u]+S[u-1] for u in range(1,a+1)]
    return sum((-1)**(u-1)*factorial(u-1)*S[u]*(-u)**b for u in range(1,a+1))

def profile(p):
    out = []
    for a in range(2,p+1):
        v = coefficient(a,p,p,2)
        if v % p == 0:
            w = coefficient(a+p-1,p,p,2)
            assert (w-v)%p == 0
            out.append((a%(p-1),v,((w-v)//p)%p))
    return out

def exceptions(p,k):
    """All s in [1,p^k+1] where the p^(2k) constant criterion fails.
    Only called if the profile has no degenerate zero mod p^2.
    """
    j=p**k; r=2*k
    M=p**r; period=(p-1)*p**(r-1)
    bad=[s for s in range(1,min(r,j+2)) if coefficient(s,j,p,r)==0]
    for a,v,D in profile(p):
        if D==0:
            assert v!=0, ('degenerate zero',p,a)
            continue
        s=r+(a-r)%(p-1)
        assert coefficient(s,j,p,1)==0
        for e in range(1,r):
            v=coefficient(s,j,p,e+1)
            assert v%p**e==0
            t=(-(v//p**e)*pow(D,-1,p))%p
            s+=t*(p-1)*p**(e-1)
        assert coefficient(s,j,p,r)==0
        s=r+(s-r)%period
        if s<=j+1:
            bad.append(s)
    return sorted(bad)

@lru_cache(None)
def partitions(a,b,j):
    """Independent connected-vertex-partition parity for K_{a,b}."""
    if a==0 or b==0:
        return int(a==b==0)
    ans=0
    for x in range(1,a+1):
        for y in range(1,b+1):
            if (x-y)%j==0:
                ans ^= ((comb(a-1,x-1)*comb(b,y))&1) & partitions(a-x,b-y,j)
    return ans

def parity_rule(s,j):
    c=(s&(s+j)).bit_count()
    return int(c%3 != (0 if s&(s+j)==s else 1))

def polynomial_value(s,j,h,m):
    assert 1<=s<=j+1
    B=[1]
    for t in range(1,s):
        B.append(h*sum(comb(t-1,b-1)*comb(t,b)*literal_coefficient(b,b)*B[t-b] for b in range(1,t+1))%m)
    return sum(comb(s,a)*comb(s+j,a+j)*literal_coefficient(a,a+j)*B[s-a] for a in range(1,s+1))%m

if __name__=='__main__':
    npar=0
    for j in range(2,61):
        for s in range(1,j+2):
            assert partitions(s,s+j,j)==parity_rule(s,j)
            npar+=1
        partitions.cache_clear()
    ncoef=0
    for p in (3,5,7,11,13,17,19,23):
        for k in (1,2):
            j=p**k
            for s in range(1,25):
                c=literal_coefficient(s,s+j)
                for r in range(1,2*k+1):
                    assert coefficient(s,j,p,r)==c%p**r
                    ncoef+=1
    nsmall=0
    for p in (3,5,7,11,13):
        for k in (1,2,3):
            j=p**k
            brute=[s for s in range(1,j+2) if coefficient(s,j,p,2*k)==0]
            assert exceptions(p,k)==brute
            nsmall+=j+1
    nlarge=0
    for p in (3,5,7,11,13,17,19,23):
        print('p',p,'profile',profile(p),flush=True)
        for k in range(1,21):
            bad=exceptions(p,k)
            assert bad==([14] if (p,k)==(17,1) else []),(p,k,bad)
            nlarge+=1
    assert all(polynomial_value(14,17,h,23)!=0 for h in range(23))
    print('PASS parity',npar,'coefficients',ncoef,'exhaustive lift checks',nsmall,'prime-exponent pairs',nlarge,'exception mod23 residues',23)
