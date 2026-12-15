#!/usr/bin/env python3
"""Exact finite regression for Agent149's all-index leading residue theorem.

The proof is symbolic; this script does not infer a universal theorem from samples.
All residue calculations use integer arithmetic, and the large factorial quotient
is computed by the exact recurrence on the p-free factors.
"""
from math import comb, factorial
from time import perf_counter


def primes_up_to(limit):
    return [p for p in range(3, limit+1, 2)
            if all(p % q for q in range(2, int(p**0.5)+1))]


def actual_quotients(p, N):
    precision = (N-2)//(p-1)+1
    modulus = p**precision
    t = 1
    ts = []
    for k in range(1, N+1):
        for i in range(p*(k-1)+1, p*k):
            t = t*i % modulus
        if k % p == 0:
            t = -t % modulus
        ts.append(t)
    for n in range(N):
        h = max(0, (n-1)//(p-1))
        q = p**h
        assert ts[0] % q == 0, (p, n, h, "lower bound")
        yield (ts[0]//q) % p
        ts = [(b-a) % modulus for a, b in zip(ts, ts[1:])]


def expected_quotients(p, N):
    # n = m-1. n=0 is the first Mahler coefficient, T_1.
    yield -1 % p
    if p == 3:
        for n in range(1, N):
            h, r0 = divmod(n-1, 2)
            r = r0+1
            if r == 2:
                normalized = 1
            else:
                normalized = 2+h
                if h >= 5:
                    normalized -= comb(h-2, 3)
            yield ((-1)**h * normalized) % p
        return
    W = ((factorial(p-1)+1)//p) % p
    D = p-2
    G = [(-1)**d * pow(d+1, -1, p) % p for d in range(D+1)]
    coeffs = [1]+[0]*D
    def initial(j):
        return 1 if j == p-1 else (-1)**(j+1)*pow(2, j, p) % p
    n = 1
    h = 0
    while n < N:
        for r in range(1, p):
            if n >= N:
                return
            val = sum(coeffs[d]*initial(r+d) for d in range(p-r))
            if r == 1 and h >= 2:
                val -= (h-1)*W
            yield (-1)**h * val % p
            n += 1
        coeffs = [sum(coeffs[k]*G[d-k] for k in range(d+1)) % p
                  for d in range(D+1)]
        h += 1


def check_ratio(p):
    M = p**3
    P = 1
    for i in range(1, p*p):
        if i % p:
            P = P*i % M
    expected = 1 if p == 3 else (1-p*p*((factorial(p-1)+1)//p)) % M
    assert -P % M == expected
    for k in range(2*p):
        ratio = 1
        for i in range(p*k+1, p*k+p*p):
            if i % p:
                ratio = ratio*i % M
        assert -ratio % M == expected, (p, k)


def main():
    start = perf_counter()
    N = 800
    total = 0
    sharp = 0
    for p in primes_up_to(101):
        a = list(actual_quotients(p, N))
        b = list(expected_quotients(p, N))
        assert len(a) == len(b) == N
        assert a == b, (p, next(n for n, (x, y) in enumerate(zip(a, b)) if x != y))
        check_ratio(p)
        total += N
        sharp += sum(x != 0 for x in a)
        if p == 3:
            for n in range(1, N):
                h, r0 = divmod(n-1, 2)
                if h >= 2 and r0 == 0:
                    assert (a[n] == 0) == (h % 9 in (0, 4, 5))
        elif p >= 5:
            for n in range(1, N):
                h, r0 = divmod(n-1, p-1)
                r = r0+1
                if r == p-2:
                    assert a[n] == (-1)**h*(1-h)*pow(2, -1, p) % p
                if r == p-3:
                    assert a[n] == (-1)**h*(3*h*h-h-6)*pow(24, -1, p) % p
    print(f"PASS: {total} exact normalized coefficients, {sharp} sharp; "
          f"{len(primes_up_to(101))} odd primes, p<=101, N={N}; "
          f"ratio congruences and explicit residue classes; {perf_counter()-start:.3f}s")


if __name__ == "__main__":
    main()
