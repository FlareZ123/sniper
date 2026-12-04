"""Exact witnesses for the complete one-negative a=a'=L stratum.

This checks explicit negative coefficients and the two section congruences.
There is no positive-prefix acceptance: the sole accepted pair W,W* has an
inherited analytic cone. Standard library only, with the adjacent shared helper.
"""

from collections import Counter
from itertools import combinations_with_replacement
from all_degree_c5_two_negative_agent57 import (
    coefficient, f, mul, section, binary_mask,
)


def mask(L, E, config, r1, r2):
    e = E + (L if config == 'C' else 0)
    ep = E + (0 if config == 'A' else L)
    D = e + ep
    return {0: 1, L: 1, D-L: 1, D: 1, e: -1,
            e-L+r2: 1, e+r1: 1}


def section_word(U, L, digits):
    R = {0: 1}
    for r in digits:
        R = section(mul(U, R), L, r)
    return R


def witness(L, E, h, config, r1, r2):
    if config in ('A', 'B'):
        assert h >= 3
        if r2 < L-1:
            m = E+2*L
        elif r1 <= L-3:
            m = E+L-1
        elif r1 == L-2:
            m = E+2*L-2
        else:
            m = E+2*L
        return L**(h-1)*m
    if h == 2:
        assert r1 > 1 or r2 > 1
        m = E+L+1 if r1 > 1 else E+L+r2+1
        return L*m
    if r2 < L-1:
        m = E+L
    elif r1 > 1:
        m = E+L+1
    else:
        m = E+2*L+2
    v = (L**(h-1)-L)//(L-1)
    return L**(h-1)*m+v


def main():
    counts = Counter()
    for L in range(6, 16):
        target = mul({0: 1, 1: 1}, f(L))
        for config in ('A', 'B', 'C'):
            for h in range(3, 7):
                E = L**h
                for r1, r2 in combinations_with_replacement(range(1, L), 2):
                    U = mask(L, E, config, r1, r2)
                    n = witness(L, E, h, config, r1, r2)
                    assert coefficient(U, L, n) == -1, (L, h, config, r1, r2, n)
                    counts['higher-delay explicit negatives'] += 1
                # The manuscript proves every central pair. These three
                # representative boundary states check the two recurrences.
                for r1, r2 in ((1, 1), (1, L-1), (L-1, L-1)):
                    U = mask(L, E, config, r1, r2)
                    digits = [0]*(h-1) if config != 'C' else [0]+[1]*(h-2)
                    R = section_word(U, L, digits)
                    assert {i: v for i, v in R.items() if i < L*L} == target
                    counts['exact section congruences'] += 1
        E = L*L
        for r1, r2 in combinations_with_replacement(range(1, L), 2):
            U = mask(L, E, 'C', r1, r2)
            binary_mask(U, L)
            counts['binary identities'] += 1
            if r1 == r2 == 1:
                D = max(U)
                U = {D-i: v for i, v in U.items()}
                r1 = r2 = L-1
                counts['explicit reversal witnesses'] += 1
            else:
                counts['lowest-delay explicit negatives'] += 1
            n = witness(L, E, 2, 'C', r1, r2)
            assert coefficient(U, L, n) == -1, (L, 'C h=2', r1, r2, n)
    for name in sorted(counts):
        print(f'{name}: {counts[name]}')
    print('PASS: all prescribed coefficients equal -1; all section congruences are exact.')
    print('Acceptance relies solely on the inherited W/W* analytic cone.')


if __name__ == '__main__':
    main()
