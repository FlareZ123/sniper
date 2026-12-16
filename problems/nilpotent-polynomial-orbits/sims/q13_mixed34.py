#!/usr/bin/env python3
"""Exact necessary residue sieve for quotient 13, s=r*ell**e (r=2,3)."""
from math import gcd
from itertools import product


def factor(n):
    assert n > 0
    out = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def divisors(f):
    ans = [1]
    for p, e in f.items():
        ans = [d*p**j for d in ans for j in range(e+1)]
    return sorted(ans)


def rep(a,j):
    return sum(a**i for i in range(j))


def triples(a, mf, nf):
    """All old parts consistent with sign, parity, coprimality, mod 13."""
    M = 1
    for p,e in mf.items(): M *= p**e
    two = M & -M
    for u in divisors(mf):
        for v in divisors(factor(M//u)):
            if u%2 == v%2 or u*v % two: continue
            if gcd(u,v) != 1: continue
            for eps in (1,-1):
                if a % 13 == 1 and eps < 0: continue
                if a % 13 != 1 and (u%13 == 0) != (eps == 1): continue
                if a > 0 and a%4 == 3 and u%2: continue
                if a < 0 and a%4 == 1 and eps < 0: continue
                if a < 0 and a%4 == 3 and (u%2 == 0) != (eps == 1): continue
                for w in divisors(nf): yield u,v,w,eps


def diffs(a,u,v,w,eps):
    K=eps*u
    D=(1 if a>0 else -1)*eps*v
    E=eps*w
    return a*K-1-D, 1+a*(a-1)*K-E


def sieve(a):
    mf,nf = factor(abs(rep(a,12))),factor(rep(a,13))
    nf.pop(13,None)  # 13 cannot divide B.
    old = set(mf)|set(nf)
    coprime = set()
    count=0
    gs=set()
    for u,v,w,eps in triples(a,mf,nf):
        count += 1
        g=gcd(*diffs(a,u,v,w,eps))
        assert g != 0, (a,u,v,w,eps)
        gs.add(g)
    for g in gs: coprime.update(factor(g))
    coprime -= old|{2,3,13}
    exceptional=[]
    for ell in sorted(old-{2,3,13}):
        m0={p:e for p,e in mf.items() if p!=ell}
        n0={p:e for p,e in nf.items() if p!=ell}
        hit=False
        for u,v,w,eps in triples(a,m0,n0):
            uv=[(u,v)]
            if ell in mf: uv += [(0,v),(u,0)]
            ws=[w,0] if ell in nf else [w]
            for (U,V),W in product(uv,ws):
                if all(d%ell == 0 for d in diffs(a,U,V,W,eps)):
                    hit=True
                    break
            if hit: break
        if hit: exceptional.append(ell)
    out=sorted(coprime|set(exceptional))
    print(f"a={a}: triples={count}; distinct gcds={len(gs)}; exceptional={exceptional}; allowed={out}")
    return count, len(gs), exceptional, out


def positive_thirteen():
    V=divisors({5:1,7:1,73:1})
    assert all(v%13 != 12 for v in V)
    assert all((8*u)%13 != 9 for u in V)
    print("positive 13-power exponent: no residue case")


if __name__ == '__main__':
    positive_thirteen()
    expected = {
        9:(5832,86,[5,7],[5,7,11,17,19,23,29,31,37,43,47,53,59,79,83,97,101,103,157,239,307,857]),
        -9:(972,68,[7,41,73,6481],[5,7,11,19,23,29,31,41,43,59,61,71,73,113,131,157,173,181,653,821,1009,4001,6481]),
        27:(34992,299,[5,7,19,37],[5,7,11,17,19,23,29,31,37,41,43,47,53,59,61,67,71,79,83,89,97,101,103,107,109,113,127,131,137,139,149,163,167,181,191,229,233,257,263,281,293,311,317,353,379,433,491,727,761,1021,1361,3319,14549]),
        -27:(46656,475,[5,19,37,73,79,157,757,530713],[5,7,11,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,97,101,103,107,109,113,127,131,139,149,157,163,167,173,179,191,193,197,199,223,227,239,271,283,307,317,331,373,383,409,419,431,461,463,499,607,643,677,757,823,863,991,1019,1223,1259,1439,2729,2953,5099,530713])
    }
    for a in (9,-9,27,-27):
        assert sieve(a) == expected[a]
