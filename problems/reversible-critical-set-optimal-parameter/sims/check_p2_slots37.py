#!/usr/bin/env python3
"""Small-instance oracle for the p=1 component and p=2 slot DPs.

Standard library only. The block DP uses identity colors and explicit subset
masks, so this is an exhaustive small-instance check, not a large-instance
implementation of the perfect-hash algorithm.
"""
from itertools import combinations, product
import random

SEED = 370214
RANDOM_TRIALS = 30000
SLOT_TRIALS = 2500


def neighbors(adj, v):
    return [u for u in range(len(adj)) if (adj[v] >> u) & 1]


def components(adj, vertices):
    unseen, out = set(vertices), []
    while unseen:
        root = next(iter(unseen)); unseen.remove(root)
        comp, stack = {root}, [root]
        while stack:
            x = stack.pop()
            for y in neighbors(adj, x):
                if y in unseen and y in vertices:
                    unseen.remove(y); comp.add(y); stack.append(y)
        out.append(comp)
    return out


def critical(adj, f, k, S):
    S = set(S)
    for v in range(len(adj)):
        d = adj[v].bit_count()
        ds = sum((adj[v] >> u) & 1 for u in S)
        if ds < (d + 1 - f[v] if v in S else f[v]):
            return False
    return True


def p1_dp(adj, f, k):
    n = len(adj)
    F = {v for v in range(n) if f[v] > k}
    ell = k - len(F)
    if ell < 0:
        return False
    comps = components(adj, set(range(n)) - F)
    compulsory, optional = [], []
    for C in comps:
        if any(not any(u in F for u in neighbors(adj, v)) for v in C):
            compulsory.append(C)
        else:
            optional.append(C)
    base = F | (set().union(*compulsory) if compulsory else set())
    used = len(base) - len(F)
    if used > ell:
        return False
    order = sorted(F)
    caps = tuple(max(0, adj[v].bit_count() + 1 - f[v]
                     - sum((adj[v] >> u) & 1 for u in base)) for v in order)
    limit = ell - used
    if any(c > limit for c in caps):
        return False
    dp = {tuple(0 for _ in order): 0}
    for C in optional:
        contrib = tuple(sum((adj[v] >> u) & 1 for u in C) for v in order)
        ndp = dict(dp)
        for state, wt in dp.items():
            nw = wt + len(C)
            if nw <= limit:
                ns = tuple(min(caps[i], state[i] + contrib[i]) for i in range(len(order)))
                ndp[ns] = min(ndp.get(ns, 10**9), nw)
        dp = ndp
    return dp.get(caps, 10**9) <= limit


def p2_slot_dp(adj, f, k):
    n = len(adj)
    F = {v for v in range(n) if f[v] > k}
    ell = k - len(F)
    if ell < 0:
        return False
    if ell == 0:
        return critical(adj, f, k, F)
    g = [adj[v].bit_count() + 1 - f[v] for v in range(n)]
    L = {v for v in range(n) if v not in F and g[v] <= k - 1}
    D = {v for v in range(n) if v not in F
         and sum((adj[v] >> u) & 1 for u in F) < f[v]}
    if len(D) > 2 * ell:
        return False
    W, Dlist, Flist = L - D, sorted(D), sorted(F)
    for zmask in range(1 << len(Dlist)):
        Z = {Dlist[i] for i in range(len(Dlist)) if zmask >> i & 1}
        if len(Z) > ell:
            continue
        B0, s = F | Z, ell - len(Z)
        Dp = [v for v in D - Z
              if sum((adj[v] >> u) & 1 for u in B0) < f[v]]
        c = {v: f[v] - sum((adj[v] >> u) & 1 for u in B0) for v in Dp}
        if any(c[v] > s for v in Dp) or sum(c.values()) > s:
            continue
        slots = [(v, j) for v in Dp for j in range(c[v])]
        slot_index = {slot: i for i, slot in enumerate(slots)}
        full_slots = (1 << len(slots)) - 1
        caps = tuple(max(0, g[v] - sum((adj[v] >> u) & 1 for u in B0)) for v in Flist)
        if any(x > s for x in caps):
            continue
        U, blocks = sorted(Z | W), []
        for mask in range(1, 1 << len(U)):
            if mask.bit_count() > ell:
                continue
            B = {U[i] for i in range(len(U)) if mask >> i & 1}
            if len(components(adj, B)) != 1:
                continue
            if any(sum((adj[x] >> u) & 1 for u in F | B) < g[x] for x in B):
                continue
            avail, valid = {}, True
            for v in Dp:
                avail[v] = min(c[v], sum(1 for y in B & W if adj[y] >> v & 1))
            for y in B & W:
                if sum((adj[y] >> v) & 1 for v in Dp) > 1:
                    valid = False
                    break
            if not valid:
                continue
            possible = [0]
            for v in Dp:
                idxs, nxt = [slot_index[(v, j)] for j in range(c[v])], []
                for base in possible:
                    for sub in range(1 << c[v]):
                        if sub.bit_count() <= avail[v]:
                            nxt.append(base | sum(1 << idxs[j] for j in range(c[v]) if sub >> j & 1))
                possible = nxt
            fc = tuple(sum((adj[v] >> u) & 1 for u in B & W) for v in Flist)
            bm = sum(1 << v for v in B)
            zm = sum(1 << i for i, v in enumerate(Dlist) if v in B)
            blocks.append((bm, zm, fc, possible))
        # Identity colors make vertex-disjointness exact in this finite oracle.
        states = {(0, 0, tuple(0 for _ in Flist), 0)}
        for bm, zm, fc, masks in blocks:
            for used, uz, oldfc, oldslots in list(states):
                if used & bm or (used | bm).bit_count() > ell:
                    continue
                newfc = tuple(min(caps[i], oldfc[i] + fc[i]) for i in range(len(Flist)))
                for sm in masks:
                    states.add((used | bm, uz | zm, newfc, oldslots | sm))
        full_z = sum(1 << i for i, v in enumerate(Dlist) if v in Z)
        if any(uz == full_z and fc == caps and sm == full_slots
               for _, uz, fc, sm in states):
            return True
    return False


def random_instance(rng):
    n = rng.randint(2, 9); adj = [0] * n
    for i in range(n):
        for j in range(i + 1, n):
            if rng.random() < rng.uniform(0.1, 0.8):
                adj[i] |= 1 << j; adj[j] |= 1 << i
    k = rng.randint(1, n - 1); f = []
    for v in range(n):
        d = adj[v].bit_count()
        choices = list(range(1, min(2, d + 1) + 1))
        if d + 1 > k:
            choices += [x for x in range(k + 1, d + 2) if x not in choices]
        f.append(rng.choice(choices))
    return adj, f, k


def brute_exists(adj, f, k):
    n = len(adj)
    return any(critical(adj, f, k, {v for v in range(n) if mask >> v & 1})
               for mask in range(1 << n) if mask.bit_count() <= k)


def main():
    rng = random.Random(SEED)
    feasible_instances = feasible_sets = p1_instances = p1_feasible_sets = 0
    for _ in range(RANDOM_TRIALS):
        adj, f, k = random_instance(rng); n = len(adj)
        feasible = [{v for v in range(n) if mask >> v & 1}
                    for mask in range(1 << n) if mask.bit_count() <= k
                    and critical(adj, f, k, {v for v in range(n) if mask >> v & 1})]
        feasible_instances += bool(feasible)
        for S in feasible:
            feasible_sets += 1
            F = {v for v in range(n) if f[v] > k}; ell = k - len(F)
            X = S - F; g = [adj[v].bit_count() + 1 - f[v] for v in range(n)]
            D = {v for v in range(n) if v not in F and sum((adj[v] >> u) & 1 for u in F) < f[v]}
            Z, B0, s = X & D, F | (X & D), ell - len(X & D)
            W = {v for v in range(n) if v not in F and g[v] <= k - 1} - D
            Dp = [v for v in D - Z if sum((adj[v] >> u) & 1 for u in B0) < f[v]]
            c = {v: f[v] - sum((adj[v] >> u) & 1 for u in B0) for v in Dp}
            Y = X & W
            assert all(1 <= c[v] <= 2 for v in Dp) and sum(c.values()) <= s
            assert all(sum((adj[y] >> v) & 1 for v in Dp) <= 1 for y in Y)
            assert all(sum((adj[v] >> y) & 1 for y in Y) >= c[v] for v in Dp)
            chosen = set()
            for v in Dp:
                for y in [y for y in Y if adj[y] >> v & 1][:c[v]]:
                    assert y not in chosen; chosen.add(y)
            assert len(chosen) == sum(c.values())
            for B in components(adj, X):
                assert all(sum((adj[x] >> u) & 1 for u in F | B) >= g[x] for x in B)
        optional = [v for v in range(n) if f[v] <= k]
        if all(f[v] == 1 for v in optional):
            p1_instances += 1; p1_feasible_sets += len(feasible)
            assert bool(feasible) == p1_dp(adj, f, k)

    rng = random.Random(SEED + 1); slot_solutions = 0
    for _ in range(SLOT_TRIALS):
        adj, f, k = random_instance(rng)
        brute, dp = brute_exists(adj, f, k), p2_slot_dp(adj, f, k)
        assert brute == dp, (adj, f, k, brute, dp)
        slot_solutions += brute

    exhaustive = exhaustive_feasible = exhaustive_p1 = 0
    for n in range(2, 5):
        pairs = list(combinations(range(n), 2))
        for emask in range(1 << len(pairs)):
            adj = [0] * n
            for i, (u, v) in enumerate(pairs):
                if emask >> i & 1: adj[u] |= 1 << v; adj[v] |= 1 << u
            ds = [adj[v].bit_count() for v in range(n)]
            for k in range(1, n):
                choices = [list(range(1, min(2, d + 1) + 1)) + [x for x in range(k + 1, d + 2) if x > 2] for d in ds]
                for f in product(*choices):
                    if any(f[v] > 2 and f[v] <= k for v in range(n)): continue
                    brute, dp = brute_exists(adj, f, k), p2_slot_dp(adj, f, k)
                    assert brute == dp, (n, emask, k, f, brute, dp)
                    exhaustive += 1; exhaustive_feasible += brute
                    if all(f[v] == 1 for v in range(n) if f[v] <= k):
                        assert brute == p1_dp(adj, f, k)
                        exhaustive_p1 += 1

    print({"seed": SEED, "random_instances": RANDOM_TRIALS,
           "random_feasible_instances": feasible_instances,
           "random_feasible_sets_checked": feasible_sets,
           "random_p1_instances": p1_instances,
           "random_p1_feasible_sets": p1_feasible_sets,
           "p2_slot_dp_random_trials": SLOT_TRIALS,
           "p2_slot_dp_random_solutions": slot_solutions,
           "exhaustive_p2_instances_n_le_4": exhaustive,
           "exhaustive_p2_feasible_instances": exhaustive_feasible,
           "exhaustive_p1_instances": exhaustive_p1,
           "status": "PASS"})


if __name__ == "__main__":
    main()
