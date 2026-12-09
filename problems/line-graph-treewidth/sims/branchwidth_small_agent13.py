#!/usr/bin/env python3
"""Exact certificate for the four small odd-degree branchwidth cases.
No external dependencies. All arithmetic is integer.
"""
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product


def local_certificate(w, D, H):
    s = D // 2
    assert D + (w - 1) * s <= H
    types = [p for p in product(range(1, s + 1), repeat=3)
             if sum(p) <= D and 2 * max(p) <= sum(p)]
    checked = 0
    for m in range(w + 1):
        for profile in combinations_with_replacement(types, m):
            checked += 1
            ds = [sum(p) for p in profile]
            totals = [sum(p[f] for p in profile) for f in range(3)]
            center_budget = H - s * (3 * (w - m) // 2)
            # Search largest branches first; all 3^m assignments are allowed.
            orders = [sorted(range(3), key=lambda f: (-p[f], f)) for p in profile]
            for choice in product(*orders):
                if sum(d - p[f] for d, p, f in zip(ds, profile, choice)) > center_budget:
                    continue
                for f in range(3):
                    group = tuple(i for i, g in enumerate(choice) if g == f)
                    base = (w - m) * s + totals[f]
                    # Order from farthest to nearest the original median.
                    for order in permutations(group):
                        extra = 0
                        for i in order:
                            p = profile[i][f]
                            if base + ds[i] - p + extra > H:
                                break
                            extra += ds[i] - 2 * p
                        else:
                            break
                    else:
                        break
                else:
                    break
            else:
                raise AssertionError((w, D, H, profile))
    print(f"local: w={w} D={D} H={H} types={len(types)} profiles={checked} all feasible")
    return checked


def core_optimum(s):
    # Weighted line graph of a complete bipartite graph with 3 roots and
    # 3 arms. Every root has multiplicities (1,s,s).
    nodes = list(product(range(3), repeat=2))
    n = len(nodes)
    all_mask = (1 << n) - 1
    weight = [1 if j == 0 else s for i, j in nodes]
    adj = [sum(1 << v for v, (k, l) in enumerate(nodes)
               if u != v and (i == k or j == l))
           for u, (i, j) in enumerate(nodes)]
    ws = [sum(weight[i] for i in range(n) if mask >> i & 1)
          for mask in range(1 << n)]

    def fill_neighbors(i, rem):
        # A fill edge exists iff the original graph has a path whose
        # internal vertices were already eliminated.
        eliminated = all_mask ^ rem
        reached = adj[i] & eliminated
        while True:
            more = reached
            for j in range(n):
                if reached >> j & 1:
                    more |= adj[j] & eliminated
            if more == reached:
                break
            reached = more
        nb = adj[i]
        for j in range(n):
            if reached >> j & 1:
                nb |= adj[j]
        return (nb & rem) & ~(1 << i)

    @lru_cache(None)
    def opt(rem):
        if rem == 0:
            return 0
        return min(max(ws[fill_neighbors(i, rem)] + weight[i],
                       opt(rem ^ (1 << i)))
                   for i in range(n) if rem >> i & 1)

    value = opt(all_mask)
    assert value == {2: 10, 3: 14}[s]
    print(f"core: s={s} support={n} subsets={opt.cache_info().currsize} optimal maximum bag={value}")
    return value


if __name__ == "__main__":
    count = sum(local_certificate(*case) for case in
                [(3, 5, 10), (3, 7, 14), (4, 7, 18), (5, 7, 22)])
    assert count == 65647
    core_optimum(2)
    core_optimum(3)
    print("all certificates passed")
