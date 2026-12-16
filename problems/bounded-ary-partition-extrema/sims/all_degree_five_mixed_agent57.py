"""Exact arithmetic for the complete mixed one-negative exclusion.

Checks only prescribed identities and negative witnesses; no positive-prefix
acceptance. Uses the adjacent standalone shared polynomial/coefficient helper.
"""

from collections import Counter
from all_degree_c5_two_negative_agent57 import coefficient, binary_mask


def cantor_digits(n, L, digits):
    if n < 0 or n >= L**digits:
        return False
    while n:
        n, d = divmod(n, L)
        if d > 1:
            return False
    return True


def mask(A, C, q, delta, r):
    T = A*q
    E = T+A
    return {0: 1, A: 1, E: -1, 2*T+A: 1, 2*T+A+C: 1,
            E-delta: 1, E+r: 1}


def p_delta(A, q, h, delta, L):
    n = q*delta
    return int(n % A == 0 and cantor_digits(1+n//A, L, h))


def j_coeff(n, A, L, h):
    if n < 0 or n % (A*L):
        return 0
    return int(cantor_digits(n//(A*L), L, h-1))


def first_identity(A, C, L, h, delta, r):
    q = L**h
    E = A*(q+1)
    U = mask(A, C, q, delta, r)
    got = coefficient(U, L, q*E+A)
    want = -1+p_delta(A, q, h, delta, L)+int(A == q*r)
    assert got == want, ('first', A, C, L, h, delta, r, got, want)


def maximal_identities(A, C, L, h, delta, r):
    q = L**h
    E = A*(q+1)
    M = A*(q-1)//(L-1)
    ell = M//q
    assert A >= C and ell+delta+r < A
    U = mask(A, C, q, delta, r)
    upper = q*(E+r+A)+M
    lower = q*(E-delta+A)+M
    want_upper = -1+j_coeff(C-q*r, A, L, h)
    want_lower = (-1-j_coeff(q*(delta+r), A, L, h)
                  +j_coeff(q*delta, A, L, h)
                  +j_coeff(C+q*delta, A, L, h))
    assert coefficient(U, L, upper) == want_upper, (
        'upper', A, C, L, h, delta, r, upper, want_upper)
    assert coefficient(U, L, lower) == want_lower, (
        'lower', A, C, L, h, delta, r, lower, want_lower)


def negative_witness(A, C, L, h, delta, r, upper):
    q = L**h
    E = A*(q+1)
    M = A*(q-1)//(L-1)
    shift = r if upper else -delta
    n = q*(E+A+shift)+M
    U = mask(A, C, q, delta, r)
    assert coefficient(U, L, n) == -1, (
        'negative', A, C, L, h, delta, r, upper, n)


def main():
    counts = Counter()
    # These are all three section identities, tested before imposing the
    # restrictive necessary digit forms. Both orientations of the first
    # identity are checked, including the Laurent boundary q|A.
    for L in range(6, 11):
        pairs = ((1, 1), (1, L-1), (L-1, 1), (2, 2), (L//2, L//2))
        for h in range(1, 5):
            for k in range(1, h+1):
                for a in (L, L+1, L+2, 2*L, L*L, L*L+1):
                    ap = a*L**(h-k)
                    for delta, r in pairs:
                        first_identity(a, ap, L, h, delta, r)
                        first_identity(ap, a, L, k, r, delta)
                        counts['first-state identities'] += 2
                        M = ap*(L**k-1)//(L-1)
                        if M//L**k+delta+r < ap:
                            maximal_identities(ap, a, L, k, r, delta)
                            counts['maximal-word identities'] += 2
                    binary_mask(mask(a, ap, L**h, 1, 1), L)
                    counts['binary identities'] += 1
    # Complete type I / type I parameter constraints: witness is reversed.
    for L in range(6, 16):
        for h in range(2, 7):
            for k in range(1, h+1):
                for s in range(1, h):
                    v = s+h-k
                    if not (s <= v < k):
                        continue
                    for d in range(1, L//2+1):
                        a, ap = d*L**s, d*L**v
                        negative_witness(ap, a, L, k, d, d, True)
                        counts['type I-I explicit negatives'] += 1
        # Type I / type II, again in the reversed orientation.
        for h in range(3, 8):
            for s in range(1, h):
                if (s+h) % 2:
                    continue
                k = (s+h)//2
                for delta in range(1, L):
                    for r in range(1, L-delta+1):
                        a, ap = delta*L**s, delta*L**k
                        negative_witness(ap, a, L, k, r, delta, True)
                        counts['type I-II explicit negatives'] += 1
        # Type II / type II: the lower witness excludes even the h=1 case.
        for h in range(1, 7):
            for d in range(1, L//2+1):
                a = d*L**h
                negative_witness(a, a, L, h, d, d, False)
                counts['type II-II explicit negatives'] += 1
    for name in sorted(counts):
        print(f'{name}: {counts[name]}')
    print('PASS: all section formulas exact; all prescribed exclusions equal -1.')
    print('No finite positive prefix is used to accept a mask.')


if __name__ == '__main__':
    main()
