"""Independent exact diagnostics for Agent 3's weighted 2-primary star theorem.
No sampling is needed for the finite base. Larger cases are sanity checks only.
"""
from math import comb, gcd, isqrt


def partitions(n, top=None):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, n if top is None else top), 0, -1):
            for tail in partitions(n-a, a):
                yield (a,) + tail


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p)+1))


def coefficients(s, R):
    N = 2**s
    return [sum(gcd(a, R)*comb(N+1, 1+a*2**i)
                for a in range(1, 2**(s-i)+1, 2))
            for i in range(1, s+1)]


def v2(x):
    assert x > 0
    return (x & -x).bit_length()-1


def signatures(n, R):
    cs = coefficients(n//2, R)
    return [sum(c*2**sum(min(a, i) for a in lam)
                for i, c in enumerate(cs, 1))
            for lam in partitions(n)]


def check():
    reps = [3]+[3*p for p in range(5, 64, 4) if prime(p)]
    assert reps == [3,15,39,51,87,111,123,159,183]
    base_cases = base_types = 0
    for n in range(2, 16):
        for R in reps:
            vals = signatures(n, R)
            assert len(vals) == len(set(vals))
            assert len(vals) == len({x % 2**32 for x in vals})
            base_cases += 1
            base_types += len(vals)
    print('finite base:', base_cases, 'cases,', base_types, 'types')
    coeff_checks = 0
    for s in range(8, 12):
        N = 2**s
        B = comb(N+1, N//2+1)
        for R in [3]+[3*p for p in range(5, N//2, 4) if prime(p)]:
            cs = coefficients(s, R)
            assert cs[-1] == 1 and v2(cs[-2]) == 1
            assert cs[-3] > 64 and 2*cs[-3]+8 < B and v2(cs[-3]) >= 3
            for i, C in enumerate(cs[:-3], 1):
                r = s-i
                assert v2(C) == r+1 and C < 2**r*B
                coeff_checks += 1
    print('larger coefficient checks:', coeff_checks)
    print('PASS')


if __name__ == '__main__':
    check()
