#!/usr/bin/env python3
"""Exact regression checks for the prefix-discrepancy/full-grid theorem.
The proof is analytic; these tests are not a finite certificate for its scope.
"""
from fractions import Fraction
from random import Random
from itertools import product


def params(b, a):
    weights = [a*a if d % 2 == 0 else (a+1)**2 for d in range(b)]
    prefix = [0]
    for w in weights:
        prefix.append(prefix[-1]+w)
    return weights, prefix, prefix[-1]


def mass_prefix(i, b, d, weights, prefix, z):
    """Sum the first i product weights, using only d digit levels."""
    n = b**d
    assert 0 <= i <= n
    if i == n:
        return z**d
    value, factor = 0, 1
    for level in range(d-1, -1, -1):
        digit, i = divmod(i, b**level)
        value += factor*prefix[digit]*z**level
        factor *= weights[digit]
    return value


def prefix_bound(i, n, f, total, a):
    # |F(i/n)-i/n| <= 2*((a+1)^2/a^2 - 1).
    assert a*a*abs(n*f-i*total) <= 2*(2*a+1)*n*total


def compare_group(b, d, a, m, mp, h, k, pref):
    n = b**d
    assert 1 <= mp <= m and 0 <= h and 1 <= k and h+mp*k <= n
    mass = [pref(h+(j+1)*k)-pref(h+j*k) for j in range(mp)]
    assert min(mass)>0
    # q^3 * (1+4s)/(1-4s), exact integer version.
    aa, cc = a*a, (a+1)**2
    sn = cc-aa
    assert aa > 4*sn
    assert max(mass)*aa**3*(aa-4*sn) <= min(mass)*cc**3*(aa+4*sn)


def verify_coefficient(a, eta):
    s = Fraction(2*a+1, a*a)
    assert 64*s <= 3*eta
    assert (1+s)**3*(1+4*s) < (1+eta)*(1-4*s)


def main():
    prefix_cases = group_cases = grid_cases = large_cases = 0
    for b in (3,5,7):
        for d in range(1,4):
            a = 64
            w, p, z = params(b,a)
            n = b**d
            direct = [0]
            for digits in product(range(b),repeat=d):
                value=1
                for digit in digits:
                    value *= w[digit]
                direct.append(direct[-1]+value)
            assert direct[-1] == z**d
            for i,f in enumerate(direct):
                assert f == mass_prefix(i,b,d,w,p,z)
                prefix_bound(i,n,f,z**d,a)
                prefix_cases += 1
            for mp in range(1,min(b-2,n)+1):
                for k in range(1,n//mp+1):
                    for h in range(n-mp*k+1):
                        compare_group(b,d,a,b-2,mp,h,k,direct.__getitem__)
                        group_cases += 1
    rng = Random(921506593)
    for _ in range(1500):
        m = rng.choice((2,3,5,11,30,101,250))
        b = m+2
        if b%2==0:
            b+=1
        eta = rng.choice((Fraction(1),Fraction(1,10),Fraction(1,100),Fraction(1,997)))
        a = (64*eta.denominator+eta.numerator-1)//eta.numerator
        verify_coefficient(a,eta)
        d = rng.randrange(1,26)
        w,p,z = params(b,a)
        n=b**d
        pref=lambda i: mass_prefix(i,b,d,w,p,z)
        i=rng.randrange(n+1)
        prefix_bound(i,n,pref(i),z**d,a)
        mp=rng.randrange(1,m+1)
        k=rng.randrange(1,n//mp+1)
        h=rng.randrange(n-mp*k+1)
        compare_group(b,d,a,m,mp,h,k,pref)
        large_cases += 1
    for m in range(2,65):
        for n in range(1,2049):
            L=1
            while L*m<=n:
                L*=m
            t,tail=divmod(n,L)
            N=t*L
            assert 1<=t<m and 0<=tail<L<=N and N<=n<2*N
            grid_cases += 1
    print(f'PASS: {prefix_cases} exact prefixes, {group_cases} exhaustive groupings, '
          f'{large_cases} seeded large groupings, {grid_cases} complete-grid prefixes')

if __name__ == '__main__':
    main()
