"""Independent exact cooled-set diagnostic for the triangle-free theorem.

This program does not implement the author's block-compression algorithm.
It maximizes actual process length and manual length by subset recursion.
Test bases are odd cycles with paths attached at cycle vertices; they are
connected, triangle-free and nonbipartite. Duplicate whisker profiles are
removed only by cycle dihedral symmetry, not by an unproved graph invariant.
"""

from functools import lru_cache
from itertools import product
from collections import Counter
import json
import time


def compositions(total, size):
    if size == 1:
        yield (total,)
    else:
        for first in range(total + 1):
            for tail in compositions(total - first, size - 1):
                yield (first,) + tail


def canonical(profile):
    rotations = []
    for v in (profile, profile[::-1]):
        rotations += [v[k:] + v[:k] for k in range(len(v))]
    return min(rotations)


def base_graph(profile):
    c = len(profile)
    n = c + sum(profile)
    adj = [0] * n
    def edge(a, b):
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    for i in range(c):
        edge(i, (i + 1) % c)
    nxt = c
    for i, count in enumerate(profile):
        prev = i
        for _ in range(count):
            edge(prev, nxt)
            prev, nxt = nxt, nxt + 1
    return adj


def doubled_independent(adj):
    ans = [0] * (2 * len(adj))
    for i, neighbors in enumerate(adj):
        x = neighbors
        target = 0
        while x:
            bit = x & -x
            j = bit.bit_length() - 1
            target |= 3 << (2 * j)
            x -= bit
        ans[2 * i] = ans[2 * i + 1] = target
    return ans


def exact_lengths(adj):
    n = len(adj)
    full = (1 << n) - 1
    @lru_cache(None)
    def after_round(mask):
        if mask == full:
            return (0, 0)
        expanded = mask
        x = mask
        while x:
            bit = x & -x
            expanded |= adj[bit.bit_length() - 1]
            x -= bit
        if expanded == full:
            return (1, 0)
        best_total = best_manual = 0
        candidates = full ^ expanded
        while candidates:
            bit = candidates & -candidates
            total, manual = after_round(expanded | bit)
            best_total = max(best_total, 1 + total)
            best_manual = max(best_manual, 1 + manual)
            candidates -= bit
        return best_total, best_manual
    initial = [after_round(1 << v) for v in range(n)]
    return 1 + max(t for t, _ in initial), 1 + max(m for _, m in initial), after_round.cache_info().currsize


def run():
    start = time.perf_counter()
    records = []
    states = 0
    for cycle, extra_max in ((5, 6), (7, 4), (9, 2)):
        seen = set()
        for extra in range(extra_max + 1):
            for profile in compositions(extra, cycle):
                key = canonical(profile)
                if key in seen:
                    continue
                seen.add(key)
                adj = base_graph(key)
                cl, _, a_states = exact_lengths(adj)
                product_cl, product_manual, b_states = exact_lengths(doubled_independent(adj))
                states += a_states + b_states
                assert 3 * product_manual <= 4 * cl, (key, cl, product_manual)
                assert product_cl <= 4 * cl // 3 + 1, (key, cl, product_cl)
                records.append({"cycle": cycle, "whiskers": key, "n": len(adj), "CL_base": cl, "CL_product": product_cl, "manual_product": product_manual})
    summary = {"verdict": "PASS", "graphs": len(records), "memoized_states": states,
               "orders": dict(sorted(Counter(r["n"] for r in records).items())),
               "cycles": dict(sorted(Counter(r["cycle"] for r in records).items())),
               "max_manual": max(r["manual_product"] for r in records),
               "sharp_product_cases": sum(r["CL_product"] == 4*r["CL_base"]//3+1 for r in records),
               "elapsed_seconds": time.perf_counter() - start}
    print(json.dumps({"summary": summary, "records": records}, indent=2))


if __name__ == "__main__":
    run()
