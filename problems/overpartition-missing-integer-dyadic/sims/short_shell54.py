#!/usr/bin/env python3
"""Exact diagnostics for the short-shell recurrence (Agent54).
No asymptotic or infinite periodicity is inferred from these checks.
"""
from argparse import ArgumentParser
from functools import lru_cache
from math import isqrt


def primes_to(n):
    p = bytearray(b'\x01') * (n + 1)
    p[:2] = b'\x00\x00'
    for i in range(2, isqrt(n) + 1):
        if p[i]:
            p[i*i:n+1:i] = b'\x00' * ((n-i*i)//i+1)
    return [i for i in range(2, n+1) if p[i]]


def divisors(q, primes):
    out = [1]
    for p in primes:
        if p*p > q:
            break
        if q % p:
            continue
        old = out[:]
        pk = 1
        while q % p == 0:
            q //= p
            pk *= p
            out.extend(x*pk for x in old)
    if q > 1:
        out.extend(x*q for x in out[:])
    return out


def weight(d, r, u):
    # u is the initial signed coordinate of an L-run.
    if d % 2 == 0:
        return 2 if r == 1 else int(r == 2)
    return int(r == 1 or (r == 2 and u % 2 == 0))


def stats(N, primes):
    """Return S, number of L-runs, even-invariant L-runs, weighted short L-runs.
    Enumerate divisors at negative u. Every nonempty L-run starts at u<0;
    an all-nonnegative run could be extended backwards, and conversely.
    """
    m = isqrt(N-1)
    S = L = E = T = 0
    for v in range(1, m+1):
        u = -v
        q = N-u*u
        ds = divisors(q, primes)
        if v % 2:
            S += len(ds)
        for d in ds:
            if d % 2 == 0 and (q//d) % 2 == 0:
                continue
            if u-d >= -m:
                continue
            r = (m-u)//d
            if r:
                L += 1
                E += int(d % 2 == 0)
                T += weight(d, r, u)
    return S, L, E, T


def shell_residues(N):
    """Independent direct annular enumeration, no divisor factorization."""
    m = isqrt(N-1)
    T = 0
    for d in range((m+2)//2, 2*m+1):
        for j in range(d):
            u = -m+j
            r = (2*m-j)//d
            if r not in (1, 2):
                continue
            q = N-u*u
            if q <= 0 or q % d:
                continue
            if d % 2 == 0 and (q//d) % 2 == 0:
                continue
            T += weight(d, r, u)
    return T


def endpoint_shell(N, primes):
    """Independent positive endpoint/unique O-vertex count."""
    m = isqrt(N-1)
    T = 0
    for u in range(1, m+1):
        q = N-u*u
        for d in divisors(q, primes):
            if u % 2:
                # An odd-invariant run has exactly one odd vertex and >=1 edge.
                if d % 2 and 2*d >= m+u+1 and d <= m+u:
                    T += 2
            else:
                if d % 2 or (q//d) % 2 == 0 or u+d <= m:
                    continue
                r = (u+m)//d
                if r == 1:
                    T += 2
                elif r == 2:
                    T += 1
    return T


def boundary(N):
    x = isqrt(N)
    return x if x*x == N else 0


def main():
    ap = ArgumentParser()
    ap.add_argument('--max-n', type=int, default=2048)
    ap.add_argument('--max-power', type=int, default=24)
    ap.add_argument('--max-residue-n', type=int, default=4096)
    a = ap.parse_args()
    primes = primes_to(isqrt(max(16*a.max_n, 1 << a.max_power)))
    get = lru_cache(None)(lambda N: stats(N, primes))
    cases = sorted(set(range(8, a.max_n+1, 8)) |
                   {1 << n for n in range(3, a.max_power-3)})
    direct = 0
    for N in cases:
        S, L, E, T = get(N)
        Sm, _, _, _ = get(N//4)
        S1, _, E1, _ = get(4*N)
        S2, _, _, _ = get(16*N)
        b = boundary(N)
        assert S1 == 2*S+2*E+b, ('S lift',N)
        assert L == S1-S-2*Sm-b, ('length',N)
        assert E1 == L+E-T, ('short transfer',N)
        assert 2*T == 5*S1-S2-4*S-4*Sm-b, ('short recurrence',N)
        assert T == endpoint_shell(N, primes), ('positive endpoints',N)
        if N <= a.max_residue_n:
            assert T == shell_residues(N), ('root residues',N)
            direct += 1
    print(f'PASS {len(cases)} exact recurrence / endpoint cases; {direct} literal annulus checks')
    for n in range(8, a.max_power-3):
        S1 = get(1 << (n+2))[0]
        S2 = get(1 << (n+4))[0]
        T = get(1 << n)[3]
        assert T % 2 == 0
        assert (S2-S1-8+2*T) % 16 == 0
        print(f'n={n:2d} T={T:8d} T mod8={T%8} D(S) mod16={(S2-S1)%16}')
    print('PASS dyadic mod-16 differences; finite evidence only')


if __name__ == '__main__':
    main()
