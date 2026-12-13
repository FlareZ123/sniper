#!/usr/bin/env python3
"""Exact finite certificate for <=4 distinct maximal-density types.
See finite-padding-agent62.md for why only the checked ranges remain.
Standard library only; all arithmetic, including beta selection, is integer.
No bound on lower-density blocks or isolates is imposed.
"""
from collections import Counter
from itertools import combinations
from math import gcd, lcm

D = 100000
CS = tuple(range(4, 17))


def inverse_certificate(s, K, m):
    """Find beta=b/D and C with beta^K+beta^s<=1 and (I_C)."""
    assert K >= s and m >= 1
    target = D**K
    ds = D**(K-s)
    def valid_beta(b):
        return b**K + b**s * ds <= target
    lo, hi = 9*D//10, D
    if not valid_beta(lo):
        return None
    while hi-lo > 1:
        b = (lo+hi)//2
        if valid_beta(b):
            lo = b
        else:
            hi = b
    b = lo
    assert valid_beta(b)
    for C in CS:
        lhs = (1 + 2**m) * ((C+2)*(D-b))**s * C*(C-1)
        rhs = (C-2)*C**s*(D**s-b**s)
        if lhs < rhs:
            return b, C
    return None


def cap(s, r, m):
    """K >= returned threshold suffices, using returned exact certificate."""
    K0 = (4*r-2)*(m+1)
    cert = inverse_certificate(s, K0, m)
    if cert is not None:
        return K0, cert
    lo, hi = K0, 2*K0
    while inverse_certificate(s, hi, m) is None:
        lo, hi = hi, 2*hi
    while hi-lo > 1:
        K = (lo+hi)//2
        if inverse_certificate(s, K, m) is None:
            lo = K
        else:
            hi = K
    cert = inverse_certificate(s, hi, m)
    assert cert is not None
    return hi, cert


def exterior(es, ns, s):
    """Exact exterior-ray graph; no floating-point angles."""
    E = sum(e*n for e,n in zip(es,ns))
    g = gcd(E,s)
    if g <= 2:
        return 'g<=2'
    by_v2 = Counter()
    for e,n in zip(es,ns):
        by_v2[e & -e] += n
    if max(by_v2.values()) >= 2*g:
        return 'heavy'
    den = 2*lcm(*es)
    mult = Counter()
    for e,n in zip(es,ns):
        step = den//(2*e)
        for j in range(e):
            mult[(2*j+1)*step] += n
    before, edges = 0, set()
    eps = 1-s%2
    for a,M in sorted(mult.items()):
        # lo <= label <= hi, including both endpoints.
        lo = E*a + (before-eps)*den
        hi = lo + M*den
        low, high = (lo+2*den-1)//(2*den), hi//(2*den)
        for l in range(low, high):
            edges.add(l % g)
        if len(edges) >= g-1:
            return 'exterior'
        before += M
    return None


def densities(U):
    """All densities admitting a biclique of order <= U."""
    out = set()
    for b in range(1,U//2+1):
        for a in range(b,U-b+1):
            d = gcd(a*b,a+b)
            out.add((a*b//d,(a+b)//d))
    return sorted(out)


def types_at(h, Kmax):
    """All types at reduced h=p/q with order < Kmax."""
    p,q = h
    out = []
    for b in range(p//q+1,2*p//q+1):
        numerator, denominator = p*b, q*b-p
        if numerator % denominator:
            continue
        a = numerator//denominator
        if a >= b and a+b < Kmax:
            out.append((a+b,a,b))
    return sorted(out)


def multiplicities(ks,s,Kmax):
    """All positive <= 2s-1 multiplicities with weighted sum < Kmax."""
    r = len(ks)
    suffix = [0]*(r+1)
    for i in range(r-1,-1,-1):
        suffix[i] = suffix[i+1]+ks[i]
    def go(i,rem,ns):
        if i == r:
            yield ns
            return
        limit = min(2*s-1,(rem-suffix[i+1])//ks[i])
        for x in range(1,limit+1):
            yield from go(i+1,rem-x*ks[i],ns+(x,))
    yield from go(0,Kmax-1,())


def run(r,s):
    caps = {}
    for m in range(r-1,(r-1)*(2*s-1)+1):
        k, cert = cap(s,r,m)
        if k > (4*r-2)*(m+1):
            caps[m] = k
    if not caps:
        print(r,s,'all inverse certificates',flush=True)
        return
    U = max((k-1)//(m+1) for m,k in caps.items())
    Kmax = max(caps.values())
    counts = Counter()
    for h in densities(U):
        ts = types_at(h,Kmax)
        if len(ts)<r:
            continue
        counts['density'] += 1
        for comb in combinations(ts,r):
            ks = tuple(t[0] for t in comb)
            if sum(ks) >= Kmax:
                continue
            counts['type_sets'] += 1
            d = gcd(*ks)
            es = tuple(k//d for k in ks)
            for ns in multiplicities(ks,s,Kmax):
                n = sum(ns)
                m = n-min(ns)
                K = sum(k*x for k,x in zip(ks,ns))
                if K >= caps.get(m,0):
                    continue
                counts['residual'] += 1
                witness = exterior(es,ns,s)
                assert witness is not None, (r,s,h,comb,ns,es,K,m)
                counts[witness] += 1
    assert counts['residual'] == sum(counts[x] for x in ('g<=2','heavy','exterior'))
    print(r,s,'U',U,'Kmax',Kmax,'counts',dict(counts),flush=True)


def main():
    for s in (3,4):
        run(3,s)
    for s in range(3,11):
        run(4,s)
    print('All exact finite certificates passed.')


if __name__ == '__main__':
    main()
