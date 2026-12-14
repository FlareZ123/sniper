"""Exact rational diagnostics for the signed two-copy inequality, not its proof."""
from fractions import Fraction
from itertools import product
from random import Random


def weights(z):
    n = len(z)
    return [sum(z[g] for g in range(1, n) if (g & t).bit_count() & 1)
            for t in range(n)]


def check(z, scales):
    n, s = len(z), sum(z)
    w = weights(z)
    assert w[0] == 0 and 2 * sum(w) == n * s
    assert sum((s - 2 * v)**2 for v in w) == n * sum(v*v for v in z)
    for x in scales:
        value = sum((x**v for v in w), Fraction(0)) / n
        bound = ((1+x)/2)**s
        assert value >= bound, (z, x, value, bound)
        independent = all(v in (0, 1) for v in z) and len({
            sum(1 << i for i,g in enumerate([g for g,v in enumerate(z) if v])
                if (g&t).bit_count() & 1) for t in range(n)
        }) == 2**s if s >= 0 else False
        assert (value == bound) == independent, (z,x,value,bound)
    return len(scales)


def check_pair(z):
    n = len(z)
    w = weights(z)
    for h in range(n):
        u = weights([v if (g&h).bit_count()%2 == 0 else 0 for g,v in enumerate(z)])
        for t in range(n):
            assert w[t] + w[t^h] == w[h] + 2*u[t]
    return n*n


def main():
    scales = [Fraction(1, 13), Fraction(2, 5), Fraction(7, 8)]
    cases = comparisons = pair_checks = 0
    for r, k in [(1, 4), (2, 3), (3, 1)]:
        for a in product(range(-k,k+1), repeat=(1<<r)-1):
            z = (0,) + a
            comparisons += check(z, scales)
            pair_checks += check_pair(z)
            cases += 1
    rng = Random(11520261214)
    for r in range(2, 9):
        n = 1<<r
        for _ in range(400):
            s, k = rng.randrange(0, r+4), rng.randrange(0, 18)
            z = [0]*n
            for i in range(s+k): z[rng.randrange(1,n)] += 1
            for i in range(k): z[rng.randrange(1,n)] -= 1
            comparisons += check(z, scales)
            cases += 1
            if _ < 3 and r <= 6: pair_checks += check_pair(z)
    print(f'{cases} signed vectors, {comparisons} exact comparisons, {pair_checks} pair identities: PASS')

if __name__ == '__main__': main()
