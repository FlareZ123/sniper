#!/usr/bin/env python3
"""Independent partition/coverage audit of the small-s finite deficit-two gate.

Agent14, 2026-12-04. Standard library only, no optimizer or random sampling.
Enumerates A-count partitions then Y-count partitions within equal-A classes;
the common unit (when present) occupies a separate distinguished row. This is
independent of the author's lexicographically ordered row-triple recursion.
Weights are evaluated by a four-state coverage transfer rather than products
P_A,P_D,C. The pinned author code is used only for the final set comparison.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations_with_replacement, product
from math import factorial, prod
from pathlib import Path
import hashlib


def exp_bounds(x):
    x = F(x)
    if x < 0:
        lo, hi = exp_bounds(-x)
        return 1 / hi, 1 / lo
    assert 0 <= x <= 3
    # Exact 40-term truncation, no fixed-denominator rounding.
    lo = sum((x**k / factorial(k) for k in range(41)), F())
    hi = lo + x**41 / factorial(41) / (1 - x / 42)
    return lo, hi


def threshold(s):
    return s**s - 2*(s-1)**s + (s-2)**s + s*(s-2)**(s-2)


def admissible(s):
    e1l, e1h = exp_bounds(-1)
    e2l, e2h = exp_bounds(-2)
    p, c = 1 - e1h, e1l - e2h
    u = F(threshold(s), s**s)
    f = [max(F(), 1-(1-F(i, s))*exp_bounds(F(i, s))[1])
         for i in range(s+1)]
    pairs = {(i, j) for i in range(s+1) for j in range(s+1)
             if p*p + c*(f[i]+f[j]) + e2l*f[i]*f[j] <= u}
    common = [g for g in range(s+1)
              if 1-2*e1h + exp_bounds(-2+F(g, s))[0] <= u]
    return pairs, common


@lru_cache(None)
def bounded_partitions(total, length, low, high):
    """All nondecreasing nonnegative partitions of a fixed length."""
    if length == 0:
        return ((),) if total == 0 else ()
    if total < length*low or total > length*high:
        return ()
    return tuple((x,)+tail
                 for x in range(low, min(high, total//length)+1)
                 for tail in bounded_partitions(total-x, length-1, x, high))


def unmarked_rows(s, length, xsum, ysum, pairs):
    """Partition X first, then assign unordered Y values within X classes."""
    if min(xsum, ysum) < 0:
        return
    xmax = max(x for x, y in pairs)
    for xs in bounded_partitions(xsum, length, 0, xmax):
        groups = list(Counter(xs).items())

        def place(i, remaining, rows):
            if i == len(groups):
                if remaining == 0:
                    yield tuple(rows)
                return
            x, count = groups[i]
            choices = sorted(y for xx, y in pairs if xx == x and x+y <= s)
            for ys in combinations_with_replacement(choices, count):
                if sum(ys) <= remaining:
                    yield from place(i+1, remaining-sum(ys),
                                     rows+[(x, y, 0) for y in ys])

        yield from place(0, ysum, [])


def incidence_patterns(s, pairs, common):
    # The exact necessary bound permits at most one common color at s=6,7,8.
    assert common == [0, 1]
    for g in common:
        for x0, y0, z0 in product(range(s-g+1), range(s-g+1), range(g+1)):
            if not {(x0, 0), (0, y0), (z0, z0)} <= pairs:
                continue
            X, Y, Z = s-g-x0, s-g-y0, g-z0
            marked = [(0, 0, 0)] if Z == 0 else [
                (x, y, 1) for x in range(X+1) for y in range(Y+1)
                if x+y+1 <= s and (x+1, y+1) in pairs]
            for a, b, z in marked:
                for rows in unmarked_rows(s, s-Z, X-a, Y-b, pairs):
                    all_rows = rows+((a, b, 1),) if Z else rows
                    yield (x0, y0, z0), tuple(sorted(all_rows))


def coverage_weight(s, exterior, rows):
    """Return s^(s+2)W using integer transfer on A/D coverage states."""
    counts = [1, 0, 0, 0]
    for x, y, z in rows:
        updated = [0]*4
        for state, value in enumerate(counts):
            for mask, size in enumerate((s-x-y-z, x, y, z)):
                updated[state | mask] += value*size
        counts = updated
    x0, y0, z0 = exterior
    total = (s*s*counts[3] + s*(y0+z0)*counts[1]
             + s*(x0+z0)*counts[2] + (s*z0+x0*y0)*counts[0])
    # The other minimal transversals double exactly one base; its two chosen
    # colors have private A/D witnesses, so all other choices are ordinary.
    for i, (x, y, z) in enumerate(rows):
        total += s*x*y*prod(s-a-b-c for j, (a, b, c) in enumerate(rows) if j != i)
    return total


def load_reference():
    p = Path(__file__).with_name('finite-extension-six-agent18.py')
    b = p.read_bytes()
    actual = hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
    assert actual == '175361562db20affe778588ffaa1726a1f6255ef'
    spec = spec_from_file_location('reference', p)
    reference = module_from_spec(spec)
    spec.loader.exec_module(reference)
    return reference


def main():
    reference = load_reference()
    total = 0
    for s in (6, 7, 8):
        pairs, common = admissible(s)
        assert pairs == reference.allowed(s)
        own = set()
        survivors = set()
        for ext, rows in incidence_patterns(s, pairs, common):
            key = ext, rows
            assert key not in own
            own.add(key)
            value = coverage_weight(s, ext, rows)
            assert value == s*s*reference.weight_scaled(s, ext, rows)
            if value <= s*s*threshold(s):
                survivors.add(key)
        ref_patterns = set(reference.direct_patterns(s, pairs))
        assert own == ref_patterns
        assert survivors == reference.expected(s)
        total += len(own)
        print('PASS independent partition domain and coverage transfer:',
              s, 'patterns', len(own), 'survivors', len(survivors), flush=True)
    print('PASS all', total, 'small-s incidence patterns and 21 survivor instances')


if __name__ == '__main__':
    main()
