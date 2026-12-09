#!/usr/bin/env python3
"""Exact checks of colored first-hit and reciprocal multiplicity identities.
Finite examples do not test the effective asymptotic proof or Weil bounds.
"""
from collections import Counter
from fractions import Fraction


def factor(n):
    out = []
    ell = 2
    while ell * ell <= n:
        if n % ell == 0:
            a = 0
            while n % ell == 0:
                n //= ell
                a += 1
            out.append((ell, a))
        ell += 1
    if n > 1:
        out.append((n, 1))
    return out


def local_roots(ell, a, D):
    v = 0
    while v < a and D % ell == 0:
        D //= ell
        v += 1
    return 2 * ell**v if 2*v < a else ell**(a//2)


def root_count(fac, D):
    R = 1
    for ell, a in fac:
        R *= local_roots(ell, a, D)
    return R


def expansion(fac):
    c = {1: Fraction(1)}
    for ell, a in fac:
        terms = {1: Fraction(1)}
        prev = Fraction(1)
        for j in range(1, (a+1)//2+1):
            v = Fraction(2, local_roots(ell, a, ell**j))
            if v != prev:
                terms[ell**j] = v-prev
            prev = v
        assert sum(abs(v) for v in terms.values()) <= 3
        c = {d*e: v*w for d,v in c.items() for e,w in terms.items()}
    return c


def scan(p, r):
    j = (r*r-r-1) % p
    for i in range(p):
        if j <= i:
            return i, j
        j = (j-r) % p
    raise AssertionError('no hit')


def check(p, full):
    fac = factor(p)
    k = len(fac)
    exp = expansion(fac)
    R = [root_count(fac,D) for D in range(p)]
    if full:
        for D in range(p):
            assert R[D] == sum((t*(t+D))%p == 0 for t in range(p))
            assert sum(v for d,v in exp.items() if D%d == 0) == Fraction(2**k,R[D])
    H = Fraction(len({r*r%p for r in range(p)}) + len({(r*r+r)%p for r in range(p)}),2*p)
    assert sum(Fraction(1,x) for x in R)/p == H
    assert sum(v/d for d,v in exp.items()) == 2**k*H
    branches = Counter()
    deriv = Counter()
    total = Fraction(0)
    for r in range(p):
        i,j = scan(p,r)
        D = (2*r-i-1)%p
        branches[i,j] += 1
        deriv[D] += 1
        total += Fraction(1,R[D])
        for h in (-3,1,7):
            rp = (r+h)%p
            ip,jp = i+2*h,j-h*i-h*h-h
            assert (rp*ip+jp-(rp*rp-rp-1))%p == 0
            assert (2*rp-ip-1)%p == D
    for (i,j),n in branches.items():
        if full:
            roots = [r for r in range(p) if (r*r-(i+1)*r-j-1)%p == 0]
            assert n <= len(roots)
            assert all(R[(2*r-i-1)%p] == len(roots) for r in roots)
    assert total <= len(branches)
    total2 = sum(Fraction(deriv[D],R[D]) for D in deriv)
    assert total == total2
    return len(branches), float(H), float(total/(p*H))


def main():
    for p in range(2,301):
        check(p, True)
    print('PASS: exhaustive local roots, divisor expansion, image mean, branch inequality, affine shear and colors for p=2..300')
    print('p, branches, H, reciprocal weighted count / (p H)')
    for p in (729,1024,4096,6561,10007,19683,30030,65536,100003):
        print(p, *check(p,False))


if __name__ == '__main__':
    main()
