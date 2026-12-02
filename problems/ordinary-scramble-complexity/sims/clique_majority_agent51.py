#!/usr/bin/env python3
"""Exact majority-core solver and independent small-graph scramble oracle.

Usage: python clique_majority_agent51.py [--atlas] [--random N]
Requires networkx for the atlas/random test generator only.
Graph inputs to decide() are adjacency bit masks, C a clique mask.
"""
from itertools import combinations
from functools import lru_cache
import argparse, random, json


def bits(a):
    while a:
        x = a & -a
        yield x.bit_length() - 1
        a ^= x


def subsets(a):
    s = a
    while True:
        yield s
        if s == 0:
            break
        s = (s - 1) & a


def comps(adj, a):
    out = []
    while a:
        b = a & -a
        a ^= b
        stack = b
        while stack:
            x = stack & -stack
            stack ^= x
            y = adj[x.bit_length() - 1] & a
            stack |= y
            a ^= y
            b |= y
        out.append(b)
    return out


def cut(adj, s):
    return sum((adj[i] & ~s).bit_count() for i in bits(s))


def isclique(adj, c):
    return all((adj[i] & c).bit_count() == c.bit_count() - 1 for i in bits(c))


def minority_sets(C, k):
    c = C.bit_count()
    ids = list(bits(C))
    # Generate only feasible cardinalities, not all 2^c subsets.
    for q in range(c // 2 + 1):
        if q * (c - q) >= k:
            break
        for t in combinations(ids, q):
            yield sum(1 << x for x in t)


def decide(adj, C, k):
    """Theorem algorithm, for a clique C and b<=ceil(|C|/2)."""
    n = len(adj)
    allv = (1 << n) - 1
    assert C and isclique(adj, C)
    assert len(comps(adj, allv)) == 1
    c = C.bit_count()
    W = comps(adj, allv ^ C)
    b = max((x.bit_count() for x in W), default=0)
    if k <= 1:
        return True
    if k > n:
        return False
    if k <= c - 1:
        return True
    if b == 0:
        return False
    if k > c * b:
        return False
    assert c >= 2 and b <= (c + 1) // 2
    Qs = list(minority_sets(C, k))
    # Connected exterior sets forbidden by at least one minority shore.
    # Compute each local minimum over supersets via subset DP.
    table = {}
    forbidden = set()
    for Q in Qs:
        q = Q.bit_count()
        base = q * (c - q)
        mins = []
        for w in W:
            vals = {}
            for z in subsets(w):
                vals[z] = (sum((adj[i] & (w ^ z)).bit_count() +
                               (adj[i] & (C ^ Q)).bit_count() for i in bits(z)) +
                           sum((adj[i] & Q).bit_count() for i in bits(w ^ z)))
            # min over all supersets (local values indexed by original masks)
            for i in bits(w):
                bit = 1 << i
                for z in subsets(w ^ bit):
                    vals[z] = min(vals[z], vals[z | bit])
            mins.append(vals)
            base += vals[0]
        if base >= k:
            continue
        table[Q] = (base, mins)
        for vals in mins:
            for x, val in vals.items():
                if x and base + val - vals[0] < k:
                    forbidden.add(x)
    # R empty: all clique vertices deleted.
    if c < k:
        d = c
        for w in W:
            d += min(z.bit_count() for z in subsets(w)
                     if all(x in forbidden for x in comps(adj, w ^ z)))
        if d < k:
            return False
    # R nonempty: must be contained in some feasible minority Q.
    for Q, (base, mins) in table.items():
        for R in subsets(Q):
            if not R:
                continue
            budget = k - 1 - c + R.bit_count()
            if budget < 0:
                continue
            budget = min(budget, n - c)
            limit = k - 1 - base
            dp = {0: 0}
            for w, vals in zip(W, mins):
                choices = {}
                for z in subsets(w):
                    d = z.bit_count()
                    if d > budget:
                        continue
                    touch = 0
                    ok = True
                    for x in comps(adj, w ^ z):
                        if any(adj[i] & R for i in bits(x)):
                            touch |= x
                        elif x not in forbidden:
                            ok = False
                            break
                    if ok:
                        v = vals[touch] - vals[0]
                        if v <= limit:
                            choices[d] = min(choices.get(d, limit + 1), v)
                nxt = {}
                for d0, v0 in dp.items():
                    for d, v in choices.items():
                        if d0 + d <= budget and v0 + v <= limit:
                            nxt[d0 + d] = min(nxt.get(d0 + d, limit + 1), v0 + v)
                dp = nxt
                if not dp:
                    break
            if dp:
                return False
    return True


def oracle(adj, k):
    """Independent exact CSP: choose one component for each (k-1)-deletion,
    imposing consistent orientations on every cheap bipartition. Does not use C.
    """
    n = len(adj)
    a = (1 << n) - 1
    if k <= 1:
        return True
    if k > n:
        return False
    cheap = [s for s in range(1, a) if s & 1 and cut(adj, s) < k]
    @lru_cache(None)
    def sig(x):
        p = m = 0
        for i, s in enumerate(cheap):
            if not (x & ~s):
                p |= 1 << i
            elif not (x & s):
                m |= 1 << i
        return p, m
    domains = set()
    for d in combinations(range(n), k - 1):
        rem = a ^ sum(1 << x for x in d)
        domain = tuple(sorted(set(sig(x) for x in comps(adj, rem))))
        domains.add(domain)
    domains = tuple(sorted(domains, key=len))
    @lru_cache(None)
    def solve(p, m):
        best = None
        for dom in domains:
            if any(not (x & ~p or y & ~m) for x, y in dom):
                continue
            opts = [(p | x, m | y) for x, y in dom if not (x & m or y & p)]
            if not opts:
                return False
            if best is None or len(opts) < len(best):
                best = opts
                if len(best) == 1:
                    break
        if best is None:
            return True
        return any(solve(x, y) for x, y in best)
    return solve(0, 0)


def split_formula(adj, C):
    """C maximum clique in a split partition; connected graph."""
    c = C.bit_count()
    if c == 1:
        return 1
    I = ((1 << len(adj)) - 1) ^ C
    return c if all(any((adj[j] & C).bit_count() >= 2
                        for j in bits(adj[i] & I)) for i in bits(C)) else c - 1


def masks(g):
    return [sum(1 << j for j in g[i]) for i in range(len(g))]


def run_tests(atlas, count):
    import networkx as nx
    stats = dict(graphs=0, clique_partitions=0, threshold_checks=0,
                 split_formula_checks=0, random_graphs=0, balanced_cut_cases=0,
                 yes=0, no=0)
    def check(adj, cores):
        n = len(adj)
        a = (1 << n) - 1
        cache = {}
        for C in cores:
            c = C.bit_count()
            W = comps(adj, a ^ C)
            b = max((w.bit_count() for w in W), default=0)
            if c < 2 or b > (c + 1) // 2:
                continue
            stats['clique_partitions'] += 1
            for k in range(max(1, c - 1), min(n, max(c, c*b)) + 1):
                if k not in cache:
                    cache[k] = oracle(adj, k)
                got = decide(adj, C, k)
                assert got == cache[k], (adj, C, k, got, cache[k])
                stats['threshold_checks'] += 1
                stats['yes' if got else 'no'] += 1
                if k >= c and c % 2 == 0 and any(s & 1 and (s & C).bit_count() == c//2 and cut(adj, s) < k for s in range(1,a)):
                    stats['balanced_cut_cases'] += 1
            if b <= 1 and all((adj[i] & C).bit_count() < c for i in bits(a ^ C)):
                expected = split_formula(adj, C)
                assert oracle(adj, expected) and not oracle(adj, expected + 1), (adj,C,expected)
                stats['split_formula_checks'] += 1
    if atlas:
        for g in nx.graph_atlas_g():
            if len(g) < 2 or not nx.is_connected(g):
                continue
            adj = masks(g)
            cores = [s for s in range(1, 1 << len(g)) if isclique(adj, s)]
            check(adj, cores)
            stats['graphs'] += 1
    rng = random.Random(5120261202)
    for _ in range(count):
        c = rng.randrange(2, 8)
        b = rng.randrange(1, (c+1)//2+1)
        n = rng.randrange(c, min(11,c+2*b+3))
        adj = [0]*n
        def edge(i,j):
            adj[i] |= 1<<j
            adj[j] |= 1<<i
        for i,j in combinations(range(c),2):
            edge(i,j)
        pos=c
        while pos<n:
            size=rng.randrange(1,min(b,n-pos)+1)
            for i in range(pos+1,pos+size):
                edge(i,rng.randrange(pos,i))
            for i,j in combinations(range(pos,pos+size),2):
                if rng.random()<.35: edge(i,j)
            for i in range(pos,pos+size):
                for j in range(c):
                    if rng.random()<rng.choice([.2,.5,.8]): edge(i,j)
            if not any(adj[i] & ((1<<c)-1) for i in range(pos,pos+size)):
                edge(pos,rng.randrange(c))
            pos+=size
        check(adj, [(1<<c)-1])
        stats['random_graphs'] += 1
    print(json.dumps(stats,sort_keys=True))

if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--atlas',action='store_true')
    p.add_argument('--random',type=int,default=200)
    args=p.parse_args()
    run_tests(args.atlas,args.random)
