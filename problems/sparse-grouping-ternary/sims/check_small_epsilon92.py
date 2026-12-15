"""Exact independent tests of the rare-heavy radix construction."""
from fractions import Fraction
from random import Random
from math import comb


def weight(i, B, t, q, d):
    a = 1
    for _ in range(d):
        i, x = divmod(i, B)
        if 1 <= x <= t:
            a *= q
    return a


def prefix(e, B, t, q, d):
    """Sum weights over [0,e), without materializing the radix sequence."""
    assert 0 <= e <= B**d
    Z = B-t+t*q
    if e == B**d:
        return Z**d
    a, ans = 1, 0
    for r in range(d-1, -1, -1):
        x, e = divmod(e, B**r)
        ans += a * (x+(q-1)*min(max(x-1, 0), t)) * Z**r
        if 1 <= x <= t:
            a *= q
    return ans


def interval(h, k, B, t, q, d):
    return prefix(h+k, B, t, q, d)-prefix(h, B, t, q, d)


def heavy_count(B, t, q, d, delta):
    n, S = B**d, (B-t+t*q)**d
    return sum(comb(d, j)*t**j*(B-t)**(d-j) for j in range(d+1)
               if delta.numerator*S <= delta.denominator*n*q**j)


def main():
    pre_checks = group_checks = large_checks = moment_checks = sparse_checks = 0
    for B in range(4, 10):
        for t in range(B-1):
            for q in (1, 4, 16, 256):
                for d in (1, 2):
                    n = B**d
                    pref = [0]
                    for i in range(n):
                        pref.append(pref[-1]+weight(i, B, t, q, d))
                    for i, a in enumerate(pref):
                        assert a == prefix(i, B, t, q, d)
                        pre_checks += 1
                    for m in range(2, B-1):
                        for k in range(1, n//m+1):
                            for h in range(n-m*k+1):
                                ws = [pref[h+(j+1)*k]-pref[h+j*k] for j in range(m)]
                                assert max(ws) <= 6*q**4*min(ws)
                                group_checks += 1
    rng = Random(92017)
    for _ in range(5000):
        B = rng.randrange(4, 200)
        t = rng.randrange(B-1)
        q = rng.randrange(1, 100000)
        d = rng.randrange(1, 12)
        m = rng.randrange(2, B-1)
        n = B**d
        k = rng.randrange(1, n//m+1)
        h = rng.randrange(n-m*k+1)
        i, j = rng.randrange(m), rng.randrange(m)
        a, b = [interval(h+z*k, k, B, t, q, d) for z in (i, j)]
        assert max(a, b) <= 6*q**4*min(a, b)
        large_checks += 1
    for e in (64, 80, 96, 128, 160, 256, 512):
        epsilon = Fraction(1, 2**e)
        T = 2**(e//16)  # all selected e are multiples of 16
        for m in (2**e, 3*2**e+123):
            B, q = m+2, T*T
            t = B//T
            assert B <= 2*t*T and t*T <= B and t+1 < B
            Z1, Z2 = B-t+t*T, B-t+t*q
            assert T*Z1**2 <= 8*B*Z2
            assert 6*q**4*epsilon < 1
            moment_checks += 1
            for delta in (Fraction(1, 576), Fraction(1, 2**64), Fraction(1, 10**30)):
                d = 1
                while delta.denominator**3*Z1**(2*d) > delta.numerator**3*(B*Z2)**d:
                    d += 1
                n = B**d
                assert heavy_count(B, t, q, d, delta) <= n*delta
                sparse_checks += 1
                for _ in range(4):
                    k = rng.randrange(1, n//m+1)
                    h = rng.randrange(n-m*k+1)
                    i, j = rng.randrange(m), rng.randrange(m)
                    a, b = [interval(h+z*k, k, B, t, q, d) for z in (i, j)]
                    assert max(a, b) <= 6*q**4*min(a, b)
                    assert epsilon*max(a, b) < min(a, b)
                    large_checks += 1
    print(f"PASS: {pre_checks} direct prefix sums, {group_checks} exhaustive groupings, "
          f"{large_checks} random large block pairs, {moment_checks} rare moment checks, "
          f"{sparse_checks} exact binomial heavy-count checks")


if __name__ == '__main__':
    main()
