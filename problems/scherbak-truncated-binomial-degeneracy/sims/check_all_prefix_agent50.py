#!/usr/bin/env python3
"""Independent block-Wronskian and reduced-factor-ratio replay, standard library."""
from argparse import ArgumentParser
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd, isqrt, prod


def residual(d, nodes):
    # Column differences produce disjoint monomial blocks. Normalize by the
    # coefficient of the smallest exponent, using ratios of Vandermondes.
    low = tuple([0] + [m + 1 for m in nodes[:-1]])
    width = nodes[-1] + 1 - len(nodes)
    coeff = [Fraction(0)] * (width + 1)
    for e in product(*(range(a, m + 1) for a, m in zip(low, nodes))):
        ch = [i for i, (a, b) in enumerate(zip(low, e)) if a != b]
        chset = set(ch)
        num = den = 1
        for i in ch:
            num *= comb(d, e[i]); den *= comb(d, low[i])
            for j in range(len(e)):
                if j == i or (j in chset and j < i):
                    continue
                num *= e[max(i,j)] - e[min(i,j)]
                den *= low[max(i,j)] - low[min(i,j)]
        coeff[sum(e) - sum(low)] += Fraction(num, den)
    return coeff


def direct_bad_prefixes(d, u, v):
    nodes = tuple(m for m in range(d) if m not in (u, v))
    bad = []
    # Before both holes have been passed, degree is at most one; no double
    # roots. For quadratic prefixes, compute literal x-Wronskian residual.
    for k in range(1, len(nodes) + 1):
        if nodes[k-1] != k+1:
            continue
        c, b, a = residual(d, nodes[:k])
        assert c == 1 and a > 0 and b > 0 and a-b+c != 0
        if b*b == 4*a*c:
            bad.append(k)
    return bad


def predicted(d, u, v):
    D, r = d-u, v-u-1
    num, den = r*r*(D-r-1), r*r+4*D
    e, rem = divmod(num, den)
    return [u+r+e] if rem == 0 and 1 <= e <= D-r-2 else []


def divisors(n):
    small = [k for k in range(1, isqrt(n)+1) if n % k == 0]
    return small + [n//k for k in reversed(small) if k*k != n]


def ratio_rows(r):
    # Exact complete factor-ratio parameterization, even and odd r.
    g = gcd(r, 2)
    a, b = r//g, (r+2)//g
    scale = 4//(g*g)
    for p in divisors(a*a):
        for q in divisors(b*b):
            assert gcd(p,q) == 1
            if p <= q or (scale == 4 and p % 4 != q % 4):
                continue
            x = a*a//p
            y = b*b//q
            ell, rem1 = divmod(a*a-q*x, scale)
            D, rem2 = divmod(p*y-a*a, scale)
            assert not rem1 and not rem2
            assert ell >= 1 and D >= r+ell+2
            assert r*r*(D-r-1) == ell*(r*r+4*D)
            assert Fraction(r*r-4*ell, r*r) == Fraction(q,p)
            yield D, ell


def divisor_rows(r):
    K = r*r*(r+2)*(r+2)
    # Independent factorization of K, faster than scanning sqrt(K).
    ds = set(i*j for i in divisors(r*r) for j in divisors((r+2)**2))
    out = []
    for h in ds:
        assert K % h == 0
        if h > r*r-4 or (r*r-h) % 4:
            continue
        z = K//h-r*r
        if z % 4:
            continue
        D, e = z//4, (r*r-h)//4
        if D >= r+e+2:
            out.append((D,e))
    return set(out)


def main():
    ap = ArgumentParser()
    ap.add_argument('--wronskian-max', type=int, default=45)
    ap.add_argument('--ratio-max', type=int, default=256)
    args = ap.parse_args()
    flags = 0
    for d in range(2, args.wronskian_max+1):
        count = 0
        for u,v in combinations(range(d),2):
            p = predicted(d,u,v)
            assert direct_bad_prefixes(d,u,v) == p, (d,u,v,p)
            count += bool(p)
            flags += 1
        if d in (8,10,20,40,60):
            print('d',d,'count',count)
    nr = 0
    rows = []
    for r in range(1, args.ratio_max+1):
        a = list(ratio_rows(r))
        assert len(a) == len(set(a))
        assert set(a) == divisor_rows(r), (r,a,divisor_rows(r))
        nr += len(a)
        rows += [(r,D,e) for D,e in a]
    for d in (8,10,20,40,60,100,200):
        if d-3 <= args.ratio_max:
            got = {(d-D,d-D+r+1) for r,D,e in rows if D <= d}
            want = {(u,v) for u,v in combinations(range(d),2) if predicted(d,u,v)}
            assert got == want, (d,len(got),len(want))
            print('ratio d',d,'count',len(got))
    # Check the cubic construction and fixed-defect threshold directly.
    s=2
    for g in range(2,10001):
        while s**3 < g:
            s += 1
        r,e,D=2*s,s*(s-1),s**3+s*s+s
        assert r*r*(D-r-1) == e*(r*r+4*D)
        N0=D-g
        assert r+e <= N0 <= 4*s*s-2*s
    print('PASS',flags,'flags; ratio rows',nr,'through r',args.ratio_max,'; 9999 defects')


if __name__ == '__main__':
    main()
