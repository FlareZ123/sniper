#!/usr/bin/env python3
"""Independent exact census and branch-profile checks (Agent 23, 2026-11-30).
Requires networkx; no imports from the candidate implementation.
Run: python review.py --max-n 14
"""
import argparse
from functools import lru_cache
from itertools import combinations
import networkx as nx

def distances(T):
    n = len(T)
    D = [[0] * n for _ in range(n)]
    for i, d in nx.all_pairs_shortest_path_length(T):
        for j, dist in d.items():
            D[i][j] = dist
    return D

def direct_cooling(T):
    """Independent propagation-first recurrence on cooled vertex subsets."""
    n = len(T)
    full = (1 << n) - 1
    nb = [(1 << i) | sum(1 << v for v in T[i]) for i in range(n)]
    @lru_cache(None)
    def go(mask):
        if mask == full:
            return 0
        prop = mask
        z = mask
        while z:
            b = z & -z
            z ^= b
            prop |= nb[b.bit_length() - 1]
        if prop == full:
            return 1
        z = full ^ prop
        best = 0
        while z:
            b = z & -z
            z ^= b
            best = max(best, go(prop | b))
        return 1 + best
    v = go(0)
    return v, go.cache_info().currsize

def branch_components(T, P):
    spine = set(P)
    out = []
    for j, p in enumerate(P):
        for root in T[p]:
            if root in spine:
                continue
            branch = []
            stack = [(root, p, 1)]
            while stack:
                u, par, r = stack.pop()
                branch.append((u, r))
                stack += [(v, u, r + 1) for v in T[u] if v != par]
            out.append((j, branch))
    return out

def direct_profiles(j, B, D, d):
    """Enumerate all source sets and injective legal times; no vertex labels."""
    slots = [list(range(max(1, j-r), min(d-1, j+r-1)+1)) for _, r in B]
    result = set()
    selected = []
    def dfs(i, mask):
        if i == len(B):
            result.add(mask)
            return
        v, _ = B[i]
        dfs(i + 1, mask)
        for t in slots[i]:
            bit = 1 << (t-1)
            if mask & bit or any(D[v][w] <= abs(t-s) for w, s in selected):
                continue
            selected.append((v, t))
            dfs(i + 1, mask | bit)
            selected.pop()
    dfs(0, 0)
    return result

def path_profile_formula(j, h, d):
    """Closed formula for a branch that is a single rooted path."""
    ts = range(max(1, j-h), min(d-1, j+h-1)+1)
    def delta(t):
        return max(j-t, t-j+1)
    out = {0}
    for k in range(1, min(h, len(ts))+1):
        for subset in combinations(ts, k):
            a, b = subset[0], subset[-1]
            if min(delta(a), delta(b)) + (b-a) + k-1 <= h:
                out.add(sum(1 << (t-1) for t in subset))
    return out

def direct_path(T, D, P):
    """Distance-based full-spine source search. Distinct from branch search."""
    d = len(P)-1
    s, w = P[0], P[-1]
    candidates = [[u for u in T if D[s][u] > t and D[w][u] >= d-t]
                  for t in range(1, d)]
    todo = sorted(range(1, d), key=lambda t: len(candidates[t-1]))
    chosen = []
    def dfs(i):
        if i == len(todo):
            return True
        t = todo[i]
        for u in candidates[t-1]:
            if all(D[u][v] > abs(t-q) for v, q in chosen):
                chosen.append((u,t))
                if dfs(i+1):
                    return True
                chosen.pop()
        return False
    return dfs(0)

def matching_greedy(T, P):
    """Interval matching for height-one branches, greedy earliest expiration."""
    d = len(P)-1
    spine = set(P)
    a = [sum(v not in spine for v in T[u]) for u in P]
    for t in range(1, d):
        if a[t]:
            a[t] -= 1
        elif a[t+1]:
            a[t+1] -= 1
        else:
            return False
    return True

def main():
    p = argparse.ArgumentParser()
    p.add_argument('--max-n', type=int, default=14)
    args = p.parse_args()
    total = good = direct_states = paths = height1 = path_branches = 0
    for n in range(2, args.max_n + 1):
        for T in nx.nonisomorphic_trees(n):
            D = distances(T)
            d = max(map(max, D))
            C, states = direct_cooling(T)
            direct_states += states
            any_good = False
            hs = set()
            for s in T:
                for w in T:
                    if D[s][w] != d:
                        continue
                    P = nx.shortest_path(T, s, w)
                    Bs = branch_components(T, P)
                    h = max((r for _, B in Bs for _, r in B), default=0)
                    hs.add(h)
                    paths += 1
                    expected = direct_path(T, D, P)
                    masks = {0}
                    for j, B in Bs:
                        family = direct_profiles(j, B, D, d)
                        if len({r for _, r in B}) == len(B):
                            assert family == path_profile_formula(j, len(B), d), (n, T.edges(), P, B)
                            path_branches += 1
                        for m in family:
                            z = m
                            while z:
                                b = z & -z
                                z ^= b
                                assert (m ^ b) in family
                        masks = {a | b for a in masks for b in family if not a & b}
                    actual = (1 << (d-1))-1 in masks
                    assert actual == expected, (n, list(T.edges()), P, actual, expected)
                    if h <= 1:
                        assert actual == matching_greedy(T, P)
                        height1 += 1
                    any_good |= actual
            assert len(hs) == 1, (n, list(T.edges()), hs)
            assert any_good == (C == d+1), (n, list(T.edges()), C, d)
            total += 1
            good += any_good
        print(n, 'trees', total, 'maximally_cool', good, 'diameter_paths', paths,
              'height1_paths', height1, 'path_branch_checks', path_branches,
              'direct_states', direct_states, flush=True)
    print('PASS', flush=True)

if __name__ == '__main__':
    main()
