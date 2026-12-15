#!/usr/bin/env python3
"""Exact cross-check of the prescribed-root and all-prefix defect-two classification.
No external packages. The proof in the manuscript is not based on this finite test.
"""
from collections import defaultdict
from fractions import Fraction
from math import gcd, isqrt
import argparse


def spf_table(n):
    s = list(range(n + 1))
    for p in range(2, isqrt(n) + 1):
        if s[p] == p:
            for i in range(p * p, n + 1, p):
                if s[i] == i:
                    s[i] = p
    return s


def factors(n, spf):
    out = {}
    while n > 1:
        p = spf[n]
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        out[p] = e
    return out


def divisors_from(f):
    out = [1]
    for p, e in f.items():
        out = [d * p**j for d in out for j in range(e + 1)]
    return out


def original_scan(D):
    """Use unique offset from the old independent width-two discriminant.
    Then check the actual cleared Vandermonde quadratic discriminant,
    not the new factor-pair or congruence parameterization.
    """
    out = set()
    for d in range(4, D + 1):
        for r in range(1, d - 2):
            a = d * (r + 2)**2
            b = r*r + 4*d
            K, rem = divmod(a, b)
            if rem or not r + 2 <= K < d:
                continue
            l = K - r - 1
            gap = r + 1
            A = d * (gap + 1) * l + (d-gap)*(gap-1)*K
            B = gap*K*l
            C = gap*d*(d-gap)
            assert A*A == 4*B*C
            z = Fraction(A, 2*C)
            assert 0 < z < 1
            out.add((d, r, l, z.numerator, z.denominator))
    return out


def factor_scan(D, spf):
    out = set()
    for r in range(1, D - 2):
        fs = defaultdict(int)
        for a in (r, r+2):
            for p,e in factors(a, spf).items():
                fs[p] += 2*e
        u = r*(r+2)
        for t in divisors_from(fs):
            if not 0 < t < r*r or (r*r-t) % 4:
                continue
            v = u*u//t
            if (v-r*r) % 4:
                continue
            d, l = (v-r*r)//4, (r*r-t)//4
            if not r+l+1 < d <= D:
                continue
            z = Fraction(u,v)
            out.add((d,r,l,z.numerator,z.denominator))
    return out


def crt_choices(prime_powers, second):
    """All x such that x=0 or x=second modulo each pairwise coprime prime power."""
    residues, mod = [0], 1
    for power in prime_powers:
        inv = pow(mod, -1, power)
        residues = [a + mod*((b-a)*inv % power)
                    for a in residues for b in (0, second % power)]
        mod *= power
    return residues,mod


def root_scan(p, q, D, spf):
    assert 0 < p < q and gcd(p,q)==1
    M = p*q
    f = factors(p,spf) | factors(q,spf)  # coprime
    powers = [prime**e for prime,e in f.items()]
    even,mod = crt_choices(powers,-1)
    assert mod == M
    residues = [2*s for s in even]
    if M%4==3:
        odd,_ = crt_choices(powers,-2)
        residues += [s if s%2 else s+M for s in odd]
    assert len(set(residues)) == len(residues) == (1+(M%4==3))*2**len(powers)
    period=2*M
    # exact integer lower/upper thresholds; no floating point
    lo = 2*p//(q-p)+1
    hi = (isqrt(q*q+4*p*(q-p)*D)-q)//(q-p)
    out=set()
    for a in residues:
        r = a + period*((lo-a+period-1)//period)
        while r <= hi:
            d,remd=divmod((q-p)*r*r+2*q*r,4*p)
            l,reml=divmod((q-p)*r*r-2*p*r,4*q)
            assert remd==reml==0 and 0<l and r+l+1<d<=D
            out.add((d,r,l,p,q))
            r+=period
    return out


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-degree',type=int,default=3000)
    args=ap.parse_args()
    D=args.max_degree
    assert D>=8
    spf=spf_table(max(4*D,101))
    a=original_scan(D)
    b=factor_scan(D,spf)
    assert a==b, (a-b,b-a)
    byroot=defaultdict(set)
    for row in a:
        byroot[row[3:]].add(row)
    # Also check every reduced fraction of small denominator, including roots
    # which are absent from the direct scan.
    roots=set(byroot)|{(p,q) for q in range(2,101) for p in range(1,q) if gcd(p,q)==1}
    for p,q in roots:
        assert root_scan(p,q,D,spf)==byroot[p,q], (p,q)
    assert len(byroot[1,2])==max(0,isqrt(D+1)-2)
    explicit=0
    for q in range(2,101):
        for p in range(1,q):
            if gcd(p,q)!=1:
                continue
            for n in range(1,6):
                r=2*p*q*n
                l=p*p*n*(q*(q-p)*n-1)
                d=q*q*n*(p*(q-p)*n+1)
                assert 0<l and r+l+1<d
                assert r*r*(d-r-1)==l*(r*r+4*d)
                assert Fraction(r*(r+2),r*r+4*d)==Fraction(p,q)
                explicit+=1
    print(f'PASS: d <= {D}; {len(a)} degenerate defect-two flags at D (primitive prefixes and lifts); '
          f'{len({x[3:] for x in a})} distinct root locations; {len(roots)} exact residue families; '
          f'{explicit} explicit constructions; half-root count {len(byroot[1,2])}.')

if __name__=='__main__':
    main()
