#!/usr/bin/env python3
"""Literal closure/count oracle and independent coefficient bounds for odd high blocks."""
from argparse import ArgumentParser
from math import comb
from check_contiguous_blocks import downsets, add, shift, pad, mul, power, difference


def leq(a, b):
    n = max(len(a), len(b))
    return all(x <= y for x, y in zip(pad(a, n), pad(b, n)))


def literal(m, r, L):
    s = r+2*(L-1)
    F = m+s
    assert F % 2 == 1 and s < m and r//2 <= L+1
    high = [m+r+2*j for j in range(L)]
    G = list(range(1, m))+high
    gs = set(G)
    S = set(range(F+1))-gs
    assert all(a+b in S for a in S for b in S if a+b <= F)
    g = len(G)
    t0 = (F+1)//2
    pre = [t for t in range(t0) if 2*t+1 in S]
    u = r//2
    assert pre == [(m+r-2*d-1)//2 for d in range(u, 0, -1)]
    counts = {t: [0]*(g+1) for t in pre+[t0]}
    masks = downsets(G)
    for holes in masks:
        I = sorted(S | {x for i, x in enumerate(G) if not holes >> i & 1})
        n = g-holes.bit_count()
        counts[t0][n] += 1
        for t in pre:
            cutoff = F-(2*t+1)
            small = [a for a in I if a <= cutoff]
            if all(2*t+1+a+b not in gs for a in small for b in small
                   if a+b <= cutoff):
                counts[t][n] += 1
    # Work with full polynomials; the common free factor is included.
    full_s = m-1
    bound = [0]
    actual = [0]
    for D in range(1, u+1):
        t = (m+r-2*D-1)//2
        E = set(range(2*D, 2*(D+L), 2))
        J = set(range(D, D+L))
        assert len(E|J) >= L+min(D, L)
        assert E|J <= set(range(1, s+1))
        upper = power(full_s-min(D, L))
        assert leq(counts[t], upper)
        bound = add(bound, shift(upper, D-1))
        actual = add(actual, shift(counts[t], D-1))
    assert leq(actual, bound) and leq(bound, power(full_s))
    assert leq(shift(power(full_s), L), counts[t0])
    assert leq(shift(actual, L), counts[t0])
    return len(masks), len(counts), difference(counts, t0, g)


def main():
    ap = ArgumentParser(); ap.add_argument('--max-m', type=int, default=13)
    args = ap.parse_args()
    semis = states = strata = charge = 0
    for m in range(2, args.max_m+1):
        for r in range(1, m):
            if (m+r) % 2 != 1: continue
            for L in range(1, (m-1-r)//2+2):
                if r//2 > L+1: continue
                n, k, c = literal(m, r, L)
                semis += 1; states += n; strata += k; charge += c
    print(f'PASS: {semis} semigroups; {states} normalized ideals; '
          f'{strata} literal strata; {charge} consecutive-charge checks; '
          'all unsigned reserve bounds hold')

if __name__ == '__main__': main()
