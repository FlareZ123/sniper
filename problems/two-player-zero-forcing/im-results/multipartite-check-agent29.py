"""Exact symmetry-quotient solver for Annor--Howerton game on multipartite graphs.

Python 3, no dependencies. Run with optional upper order (default 20).
The returned pair maximizes total forces among retained outcomes, not the
entire set of retained outcomes. See adjacent manuscript for the proof.
"""
from functools import lru_cache
import sys


def partitions(n, lo=1):
    if n == 0:
        yield ()
    for k in range(lo, n+1):
        for t in partitions(n-k, k):
            yield (k,) + t


# Canonical multiset of (white_count, owner_flags): 1 Alice, 2 Bob.
# A part's colored vertex multiplicity is irrelevant to its force targets.
@lru_cache(None)
def opt(parts, turn):
    total = sum(w for w, f in parts)
    if total == 0:
        return (0, 0)
    target_flags = [0] * len(parts)
    for i, (w, f) in enumerate(parts):
        if f and total - w == 1:
            j = next(j for j, (wj, _) in enumerate(parts)
                     if j != i and wj == 1)
            target_flags[j] |= f
    own, opp = 1 << turn, 1 << (turn ^ 1)
    safe = any(w and not target_flags[i]
               for i, (w, f) in enumerate(parts))
    best = (-1, -1)
    for i, (w, f) in enumerate(parts):
        if not w or (i and parts[i] == parts[i-1]):
            continue
        force = bool(target_flags[i] & own)
        if not force and safe and (target_flags[i] & opp):
            continue
        q = list(parts)
        q[i] = (w - 1, f | own)
        a, b = opt(tuple(sorted(q)), turn ^ 1)
        pair = (a + (force and turn == 0), b + (force and turn == 1))
        if (pair[turn], pair[turn ^ 1]) > (best[turn], best[turn ^ 1]):
            best = pair
    assert min(best) >= 0
    return best


if __name__ == '__main__':
    count = 0
    upper = int(sys.argv[1]) if len(sys.argv) > 1 else 20
    for n in range(4, upper+1):
        c = 0
        for part in partitions(n):
            if len(part) < 3 or max(part) == 1:
                continue
            a, b = opt(tuple((w, 0) for w in part), 0)
            assert a + b == 2, (part, a, b)
            c += 1
        count += c
        print(n, c, opt.cache_info().currsize, flush=True)
    print('total', count)
