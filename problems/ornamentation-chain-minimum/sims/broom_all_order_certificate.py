#!/usr/bin/env python3
"""Exact finite certificate for the all-order ornamentation broom theorem.

Only checks the integer inequalities not already excluded by the terminal
fork inequality or the n >= 216 analytic bound.  No tree enumeration, no
floating point, no third-party packages.  Also exhaustively checks the
pooled-label Dyck-barrier inequality at small h as a diagnostic, not as a
substitute for its all-h FKG proof.
"""
from collections import Counter
from itertools import combinations
from math import factorial, prod, comb
from time import perf_counter


def finite_height_certificate():
    H = [1]
    for d in range(1, 216):
        H.append(H[-1] * prod(range(d, 2 * d)))
    checked = fork_excluded = 0
    for n in range(3, 216):
        D = n - 1
        m = D * (D + 1) // 2
        path, rem = divmod(factorial(m), H[D])
        assert rem == 0
        for d in range(2, D):  # k>=1, nonbroom requires d>=2
            k = n - d - 1
            j = d - 1          # monotone upper bound at largest nonbroom depth
            N = d * (d + 1) // 2 + j * k
            if N < d * (2 * d - 1):
                fork_excluded += 1
                continue
            assert d <= (2 * n + 1) // 5
            assert factorial(N) < path * H[d] * factorial(j) ** k, (n, d)
            checked += 1
    assert (checked, fork_excluded) == (8904, 13674)
    print(f'PASS: {checked} exact path-vs-upper comparisons; '
          f'{fork_excluded} height pairs excluded by terminal fork')


def barrier_diagnostic(max_h=6):
    """All nonempty admissible-prefix corridors for h <= max_h.

    For each unordered pooled rank ordering, allowed labels satisfy
    |height(t)| <= 2*a(t)-t, where a is nondecreasing.  It suffices to
    test all nondecreasing a(t) with 0<=a<=h; empty corridors are skipped.
    Count bridge paths by their absolute heights, with positive excursions.
    """
    from itertools import combinations_with_replacement
    checks = 0
    for h in range(1, max_h + 1):
        paths = Counter()
        for plus in combinations(range(2 * h), h):
            plus = set(plus)
            z = 0
            abs_path = []
            for i in range(2*h):
                z += 1 if i in plus else -1
                abs_path.append(abs(z))
            assert z == 0
            paths[tuple(abs_path)] += 1
        assert sum(paths.values()) == comb(2*h,h)
        assert len(paths) * (h+1) == comb(2*h,h)
        # At time 2h, require capacity h; lower capacities give empty sets.
        for a in combinations_with_replacement(range(h+1), 2*h-1):
            cap = tuple(2*v-i for i,v in enumerate(a+(h,),1))
            if min(cap) < 0:
                continue
            pos = total = 0
            for P,w in paths.items():
                if all(x<=c for x,c in zip(P,cap)):
                    pos += 1
                    total += w
            if total:
                assert pos*(h+1) <= total, (h,a,pos,total)
                checks += 1
    print(f'PASS: {checks} exact nonempty Dyck-barrier diagnostics through h={max_h}')


if __name__ == '__main__':
    start = perf_counter()
    finite_height_certificate()
    barrier_diagnostic()
    print(f'Elapsed: {perf_counter()-start:.3f}s')
