#!/usr/bin/env python3
"""Independent literal-face replay for Glenn et al. P3 moment extension.
No reliance on the submitted author's transfer implementation.
"""
from itertools import combinations
from math import comb, gcd


def subsets(n):
    return range(1, 1 << n)


def facts(gens, n):
    if n < 0:
        return []
    if len(gens) == 1:
        a, = gens
        return [(n // a,)] if n % a == 0 else []
    a, *tail = gens
    return [(x,) + y for x in range(n // a + 1)
            for y in facts(tail, n - a*x)]


def literal_complex_moments(gens, Z):
    k = len(gens)
    supports = [sum(1 << i for i, x in enumerate(z) if x > 0) for z in Z]
    m = len(Z)
    actual = [0] * (m + 1)
    actual[0] = 1  # empty face
    for F in subsets(m):
        common = (1 << k) - 1
        for i in range(m):
            if F >> i & 1:
                common &= supports[i]
        if common:
            h = F.bit_count()
            for r in range(h + 1):
                actual[r] += (-1)**h * comb(h, r)
    divisor = [0] * (k + 1)
    divisor[0] = 1
    for A in subsets(k):
        if any(s & A == A for s in supports):
            h = A.bit_count()
            for r in range(h + 1):
                divisor[r] += (-1)**h * comb(h, r)
    return actual, divisor


def predicted_moments(gens, n, m):
    # Use literal residual denumerants, not common-support masks.
    v = [0]*(m+1)
    for A in subsets(len(gens)):
        s = sum(g for i,g in enumerate(gens) if A >> i & 1)
        q = len(facts(gens, n-s))
        if q:
            v[q] += (-1)**(q+1+A.bit_count())
    return v


def main():
    pairs = pair_cases = moment_cases = 0
    for a,b in combinations(range(2, 21),2):
        if gcd(a,b) != 1:
            continue
        pairs += 1
        mixed = {a*x + b*y for x in range(1,b) for y in range(1,a)}
        assert len(mixed) == (a-1)*(b-1)
        for n in range(3*a*b+1):
            Z = facts((a,b),n)
            if not Z:
                continue
            actual, divisor = literal_complex_moments((a,b), Z)
            pred = predicted_moments((a,b),n,len(Z))
            assert actual[1:] == pred[1:], (a,b,n,actual,pred)
            assert actual[0] == divisor[0], (a,b,n)
            # Exact pointwise naive augmentation failure, including sign.
            expected = (1 if n == 2*a*b else 0) - (1 if n in mixed else 0)
            assert actual[1]-divisor[1] == expected, (a,b,n,actual,divisor,expected)
            pair_cases += 1
            moment_cases += len(Z)
    other = other_cases = skipped = 0
    for k in (3,4):
        for G in combinations(range(2,12), k):
            if gcd(*G) != 1:
                continue
            other += 1
            for n in range(0, 3*max(G)+1):
                Z = facts(G,n)
                if not Z:
                    continue
                if len(Z) > 10:
                    skipped += 1
                    continue
                actual, divisor = literal_complex_moments(G,Z)
                pred = predicted_moments(G,n,len(Z))
                assert actual[1:] == pred[1:], (G,n,actual,pred)
                assert actual[0] == divisor[0], (G,n)
                other_cases += 1
                moment_cases += len(Z)
    print(f'PASS {pairs} coprime pairs, {pair_cases} two-generator elements; '
          f'{other} larger generating lists, {other_cases} bounded literal elements '
          f'({skipped} skipped because >10 factorizations); '
          f'{moment_cases} positive-rank exact moment comparisons')

if __name__ == '__main__':
    main()
