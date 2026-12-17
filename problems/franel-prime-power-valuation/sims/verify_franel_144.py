#!/usr/bin/env python3
"""Independent exact regression for the higher Franel congruences (no floats)."""
from math import comb

PRIMES = (3, 5, 7, 11, 13, 17, 19, 23, 29)


def valuation(n, p):
    m = 0
    while n % p == 0:
        m += 1
        n //= p
    return m


def row(n):
    b = 1
    for k in range(n + 1):
        yield (-1)**k * b
        if k < n:
            b = b * (n-k) // (k+1)


def expected(p, q, h):
    R = h + 1
    if p == 3:
        c = R*h*(2-h)//2 if q == 1 else R*h*(4-h)//2
        return -h*p**q + c*p**(q+1)
    if q == 1:
        return -h*p*(1+R*p+R*R*p*p)
    if q == 2:
        return -h*p*p*(1+R*p*p)
    return -h*p**q


def harmonic_checks(p):
    mod = p*p
    H = [0]
    K = [0]
    for i in range(1, p):
        H.append((H[-1] + pow(i, -1, mod)) % mod)
        K.append((K[-1] + pow(i, -2, mod)) % mod)
    assert H[-1] % mod == 0 and K[-1] % p == 0
    assert (sum(x*x for x in H) - 2*(p-1)) % mod == 0
    assert (sum(x**3 for x in H) - 6) % p == 0
    assert sum(a*b for a,b in zip(H,K)) % p == 0
    # Direct block weights, not the harmonic expansion under test.
    for q in (2,3):
        modulus = p**(q+2)
        N = p**q
        V = 1
        for s in range(p**(q-1)):
            B = V-1
            for t in range(1,p):
                j = p*s+t
                V = V*(1-N*pow(j,-1,modulus)) % modulus
                B += V-1
            assert (B+N*(1-p)) % modulus == 0,(p,q,s)


def main():
    count = 0
    for p in PRIMES:
        if p >= 5:
            harmonic_checks(p)
        for q in range(1,7):
            if p**q > 10000:
                continue
            values = list(row(p**q-1))
            # Spot-check the recurrence-based binomial row independently.
            for k in (0,1,len(values)//2,len(values)-1):
                assert values[k] == (-1)**k * comb(len(values)-1,k)
            for h in sorted(set(range(1,31)) | {c*p**m for c in (1,2,7) for m in range(1,5)}):
                m = valuation(h,p)
                precision = 2 if p == 3 else 3
                modulus = p**(m+q+precision)
                S = sum(pow(u,h+1,modulus) for u in values) % modulus
                assert (S-expected(p,q,h)) % modulus == 0,(p,q,h,S,expected(p,q,h)%modulus)
                count += 1
    # Source counterexample, independently from the Lean Pascal implementation.
    assert sum(pow(comb(31,k),2**30+1,2**32) for k in range(32)) % 2**32 == 2**31
    print(f"PASS: {count} higher congruence cases, exact harmonic moments and block weights, binary residue")

if __name__ == '__main__':
    main()
