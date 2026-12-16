#!/usr/bin/env python3
"""Exact finite diagnostics for the clique x star all-q theorem.

No packages required.  The profile minimax uses only the proved conservative
one-highest-cell force after a distinct-height offer; it does not assume an
oracle returns a preferred subset.  The full-graph minimax enumerates every
reachable positive free endpoint in every returned induced subgraph, with no
greedy-closure assumption.  These checks are not hypotheses of the theorem.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import argparse

def formula(n, k, q):
    r = min(q, k - 2, n - 1)
    return n + r * (k + n - r - 3)

def norm(heights):
    """Ordinary moves: clear one-white rows and trim a unique largest prefix."""
    a = sorted(x for x in heights if x > 0)
    if len(a) < 2:
        return ()
    a[-1] = a[-2]
    return tuple(a)

def dim(heights, q):
    """Independent per-row DP for the dimension of the ladder variety."""
    h = tuple(sorted(x for x in heights if x > 0))[:-1]
    d = {0: 0}
    for x in h:
        nxt = {}
        for r, v in d.items():
            nxt[r] = max(nxt.get(r, -1), v + r)  # dependent row
            if r < q and x >= r + 1:
                nxt[r + 1] = max(nxt.get(r + 1, -1), v + x)
        d = nxt
    return max(d.values(), default=0)

def profile_check(max_rows, max_height, max_q):
    total = 0
    for q in range(1, max_q + 1):
        @lru_cache(None)
        def value(a):
            if not a:
                return 0
            nextval = {}
            for i, x in enumerate(a):
                if i and x == a[i-1]:
                    continue
                b = list(a)
                b[i] -= 1
                nextval[x] = value(norm(b))
            # Paid decrement, or offer q+1 distinct heights: the adversary
            # can select any one of them as the largest returned row.
            v = 1 + min(nextval.values())
            if len(nextval) > q:
                v = min(v, sorted(nextval.values())[q])
            return v
        count = 0
        for m in range(2, max_rows + 1):
            for a in combinations_with_replacement(range(1, max_height+1), m):
                if a[-1] != a[-2]:
                    continue
                d = dim(a, q)
                assert value(a) == d, (q, a, value(a), d)
                if len(set(a)) <= q:
                    assert any(dim(norm(a[:i]+(x-1,)+a[i+1:]), q) == d-1
                               for i, x in enumerate(a)), (q, a, d)
                else:
                    # Any highest-cell choice from a distinct-height offer
                    # preserves or reduces the dimension.
                    assert all(dim(norm(a[:i]+(x-1,)+a[i+1:]), q) <= d
                               for i, x in enumerate(a)), (q, a, d)
                count += 1
        for m in range(2, max_rows+1):
            for h in range(1, max_height+1):
                r = min(q, m-1, h)
                assert value((h,)*m) == r*(m+h-r-1)
        total += count
        print("profile q", q, "states", count, "memo", value.cache_info().currsize)
    print("PROFILE PASS", total, "stable nonempty states")

def bit_indices(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length()-1
        mask ^= low

def graph(n, k):
    full_row = (1 << n)-1
    adj = []
    for row in range(k+1):
        for j in range(n):
            a = (full_row ^ (1 << j)) << (row*n)
            if row:
                a |= 1 << j
            else:
                for i in range(1, k+1):
                    a |= 1 << (i*n+j)
            adj.append(a)
    return adj

def full_minimax(n, k, q):
    adj = graph(n, k)
    full = (1 << len(adj))-1
    def targets(b, w):
        out = 0
        for v in bit_indices(b):
            a = adj[v] & w
            if a and not (a & (a-1)):
                out |= a
        return out
    @lru_cache(None)
    def components(w):
        result = []
        while w:
            x = w & -w
            w ^= x
            c = x
            while x:
                new = 0
                for i in bit_indices(x):
                    new |= adj[i]
                x = new & w
                w ^= x
                c |= x
            result.append(c)
        return tuple(result)
    @lru_cache(None)
    def endings(b, w):
        """Every progressive endpoint after any positive number of CCR moves."""
        moves = targets(b, w)
        result = set()
        for v in bit_indices(moves):
            u = 1 << v
            nb = b | u
            result.add(nb)
            result.update(endings(nb, w ^ u))
        return frozenset(result)
    @lru_cache(None)
    def value(b):
        if b == full:
            return 0
        w = full ^ b
        # All paid moves remain available even if a free move exists.
        best = 1 + min(value(b | (1 << v)) for v in bit_indices(w))
        for v in bit_indices(targets(b, w)):
            best = min(best, value(b | (1 << v)))
            if best == 0:
                return 0
        c = components(w)
        if q >= len(c):
            return best
        # Offers of exactly q+1 suffice: a suboffer of a winning larger
        # offer only removes possible oracle responses.
        for offered in combinations(c, q+1):
            worst = 0
            for mask in range(1, 1 << len(offered)):
                wret = 0
                for i, x in enumerate(offered):
                    if (mask >> i) & 1:
                        wret |= x
                endpoints = endings(b, wret)
                if not endpoints:
                    worst = best
                    break
                worst = max(worst, min(value(x) for x in endpoints))
                if worst >= best:
                    break
            best = min(best, worst)
            if best == 0:
                break
        return best
    v = value(0)
    return v, value.cache_info().currsize, endings.cache_info().currsize

def full_check(max_vertices):
    states = endings = runs = 0
    for n in range(2, max_vertices//3+1):
        for k in range(2, max_vertices//n):
            for q in range(min(n-1, k-2)+2):
                v, s, e = full_minimax(n, k, q)
                want = formula(n,k,q)
                assert v == want, (n,k,q,v,want)
                states += s
                endings += e
                runs += 1
                print("full",n,k,q,v,s,e,flush=True)
    print("FULL PASS", runs, "games", states, "color states", endings, "response states")

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--max-rows", type=int, default=8)
    p.add_argument("--max-height", type=int, default=7)
    p.add_argument("--max-q", type=int, default=5)
    p.add_argument("--full-vertices", type=int, default=14)
    args = p.parse_args()
    profile_check(args.max_rows, args.max_height, args.max_q)
    full_check(args.full_vertices)
