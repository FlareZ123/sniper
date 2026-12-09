"""Finite arithmetic regression for the full PGU field-image proof.

Not a group enumeration or a proof of the unbounded statements.
"""
from math import gcd


def prime_divisors(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def prime_power(n, p):
    while n % p == 0:
        n //= p
    return n == 1


def run():
    ordinary = field_odd = field_even = graph = parity = 0
    for r in (2, 3, 5, 7, 11, 13, 17, 19):
        for f in range(1, 13):
            q = r**f
            for d in range(2, 25):
                M = q**d - (-1)**d
                T = M // (q + 1)
                orbit = {pow(-q, i, T) for i in range(d)} if T > 1 else {0}
                if q >= 3 and d >= 3 or q >= 4 and d == 2:
                    assert len(orbit) == d, (q, d, T)
                    ordinary += 1
                for p in prime_divisors(f):
                    if p == 2:
                        continue
                    u = r**(f//p)
                    assert pow(u, 2, T) not in orbit, (q, d, p, T)
                    field_odd += 1
                if d >= 3 and d % 2:
                    assert T > 2 and q % T not in orbit, (q, d, T)
                    field_even += 1
                    assert T % 2 == 1
                    parity += 1
            for n in range(3, 26, 2):
                h = (n-1)//2
                for p in prime_divisors(f):
                    if p == 2 or not prime_power(n, p) or (q+1) % p:
                        continue
                    # Choose q^h+1 when h is even, q^h-1 when h is odd.
                    sign = 1 if h % 2 == 0 else -1
                    M = q**h + sign
                    assert M % p and M > 2
                    # Spectrum of the asymmetry operator; graph class
                    # stability requires exact ordinary similarity.
                    spectrum = {pow(q, i, M) for i in range(h)}
                    spectrum |= {(-z) % M for z in spectrum}
                    assert r**(f//p) % M not in spectrum, (q, n, p, M)
                    if sign == -1:
                        assert len(spectrum) == 2*h, (q, n, p)
                    graph += 1
            if q % 2 and q % 4 == 1:
                for n in range(4, 25, 2):
                    assert (q**(n-1)+1) % 4 == 2
                    parity += 1
            elif q % 4 == 3:
                assert f % 2
    print(f"PASS ordinary={ordinary} odd_field={field_odd} graph_involution={field_even} graph_witness={graph} parity={parity}")


if __name__ == '__main__':
    run()
