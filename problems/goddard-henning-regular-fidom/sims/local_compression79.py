#!/usr/bin/env python3
"""Exact independent local order probability checks (no sampling).

An incidence column is encoded by a nonzero bit mask of rows whose B_i
contains the corresponding external vertex.  Every row has d occurrences.
A common column is required in the census, as the graph's v belongs to all B_i.
"""
from fractions import Fraction
from functools import lru_cache


def no_min_probability(d, columns):
    """Probability no row arrives before all its incident external vertices."""
    @lru_cache(None)
    def p(active):
        if not active:
            return Fraction(1)
        incident = [mask for mask in columns if mask & active]
        # Any first active row is a local minimum, giving zero contribution.
        # An incident external vertex arriving first blocks exactly its rows.
        return sum((p(active & ~mask) for mask in incident), Fraction()) / (
            active.bit_count() + len(incident)
        )
    return p((1 << d) - 1)


def sharp_gap(d):
    return Fraction(3 * (d-1), 2*(d+1)*(2*d-1)*(2*d+1))


def extremal_columns(d, r):
    whole = (1 << d) - 1
    left = (1 << r) - 1
    return (whole,) * (d-1) + (left, whole ^ left)


def census(d):
    """All column multiplicities, each row degree d, one common column fixed."""
    whole = (1 << d) - 1
    masks = list(range(whole, 0, -1))
    indices = [[i for i in range(d) if mask & (1 << i)] for mask in masks]
    def go(j, rem, cols):
        if j == len(masks):
            if not any(rem):
                yield tuple(cols)
            return
        bits = indices[j]
        mask = masks[j]
        hi = min(rem[i] for i in bits)
        # Once the last column capable of supplying a row is reached,
        # its entire remaining degree must be supplied there.
        lo = max((rem[i] for i in bits if mask == 1 << i), default=0)
        for k in range(lo, hi+1):
            nxt = list(rem)
            for i in bits:
                nxt[i] -= k
            yield from go(j+1, nxt, cols + [mask]*k)
    yield from go(0, [d-1]*d, [whole])


def main():
    for d in range(2, 9):
        # Exact extremal formula and endpoint optimization; small d only,
        # since the independent recursion has up to 2^d states.
        target = Fraction(1,2)-sharp_gap(d)
        vals = [no_min_probability(d, extremal_columns(d, r)) for r in range(1,d)]
        assert vals[0] == vals[-1] == max(vals) == target, (d,vals,target)
        assert no_min_probability(d, ((1<<d)-1,)*d) == Fraction(1,2)
        assert sharp_gap(d) > Fraction(1, (2*d+1)*(2*d)*(2*d-1))
        print(f'd={d}: extremal no-min={target}, gap={sharp_gap(d)}')
    for d in range(2,5):
        whole = (1 << d) - 1
        total = nonidentical = attained = 0
        target = Fraction(1,2)-sharp_gap(d)
        for cols in census(d):
            total += 1
            assert all(sum(bool(m & (1<<i)) for m in cols)==d for i in range(d))
            p = no_min_probability(d, cols)
            if cols == (whole,)*d:
                assert p == Fraction(1,2)
                continue
            nonidentical += 1
            assert p <= target, (d, cols, p, target)
            attained += p == target
        assert attained > 0
        print(f'd={d}: {total} incidence profiles, {nonidentical} nonidentical, {attained} attain sharp bound')
    print('PASS: exact recurrence and complete small incidence censuses')


if __name__ == '__main__':
    main()
