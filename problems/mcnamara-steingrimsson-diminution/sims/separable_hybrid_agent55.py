#!/usr/bin/env python3
"""Independent literal test of hybrid implication SCCs and signed-tree blocks.

No dependency on the C++ RCO code. Checks all occurrence pairs through a
requested upper length (default seven); arbitrary separable endpoints, not
just obstruction-free ones. Safety uses the actual interval graph for small n.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
import argparse


def standardize(a):
    rank = {v: i for i, v in enumerate(sorted(a))}
    return tuple(rank[v] for v in a)


@lru_cache(None)
def separable(n):
    if n == 1:
        return ((0,),)
    out = set()
    for k in range(1, n):
        for a in separable(k):
            for b in separable(n-k):
                out.add(a + tuple(x+k for x in b))
                out.add(tuple(x+n-k for x in a) + b)
    return tuple(sorted(out))


def finest(p, sign):
    """Half-open position blocks at every proper cut of the given sign."""
    n = len(p)
    q = p if sign == 1 else tuple(n-1-x for x in p)
    cuts = [0] + [i for i in range(1, n) if max(q[:i]) == i-1] + [n]
    return list(zip(cuts, cuts[1:])) if n else []


def implication_scc(p, t, a, b):
    """SCC partition on exactly the coordinates where a and b differ."""
    diff = [i for i in range(len(p)) if a[i] != b[i]]
    # Arc i->j: switch i while keeping j old is impossible.
    def valid_pair(i, j):
        u, v = b[i], a[j]
        if u == v:
            return False
        return (i < j) == (u < v) and (p[i] < p[j]) == (t[u] < t[v])
    r = {i: {i} | {j for j in diff if i != j and not valid_pair(i,j)} for i in diff}
    for k in diff:
        for i in diff:
            if k in r[i]:
                r[i] |= r[k]
    return frozenset(frozenset(j for j in r[i] if i in r[j]) for i in diff)


def tree_blocks(p, t, a, b, indices=None):
    """Predict SCCs without graph traversal, using the signed tree only."""
    if indices is None:
        indices = tuple(range(len(p)))
    if not p or a == b:
        return frozenset()
    if len(t) == 1:
        raise AssertionError('distinct occurrences in singleton')
    sign = 1 if len(finest(t, 1)) > 1 else -1
    children = finest(t, sign)
    assert len(children) > 1
    host = {j: i for i, (l,r) in enumerate(children) for j in range(l,r)}
    stable = defaultdict(list)
    out = set()
    for l,r in finest(p,sign):
        i,j = host[a[l]], host[b[l]]
        assert all(host[a[z]] == i and host[b[z]] == j for z in range(l,r))
        if i != j:
            out.add(frozenset(indices[l:r]))
        else:
            stable[i].extend(range(l,r))
    for i, ids in stable.items():
        l,r = children[i]
        out |= tree_blocks(standardize([p[z] for z in ids]),standardize(t[l:r]),
                           tuple(a[z]-l for z in ids),tuple(b[z]-l for z in ids),
                           tuple(indices[z] for z in ids))
    return frozenset(out)


def patterns(t):
    d = defaultdict(list)
    for k in range(1,len(t)+1):
        for a in combinations(range(len(t)),k):
            d[standardize([t[i] for i in a])].append(a)
    return d


@lru_cache(None)
def down(t):
    return frozenset(patterns(t))


@lru_cache(None)
def disconnected_bottoms(t):
    """Literal connectivity, independently of duplicated-block criterion."""
    P = down(t)
    bad = set()
    for s in P:
        if len(t)-len(s) < 3:
            continue
        vs = {v for v in P if len(s)<len(v)<len(t) and s in down(v)}
        # Every comparability edge can be replaced by saturated steps, so
        # the ordinary undirected Hasse graph suffices.
        adj = {v:set() for v in vs}
        for v in vs:
            for i in range(len(v)):
                w = standardize(v[:i]+v[i+1:])
                if w in vs:
                    adj[v].add(w);adj[w].add(v)
        seen = {next(iter(vs))}
        todo = list(seen)
        while todo:
            v = todo.pop()
            for w in adj[v]-seen:
                seen.add(w);todo.append(w)
        if seen != vs:
            bad.add(s)
    return frozenset(bad)


def census(n):
    pairs = tops = intervals = safe = witnesses = 0
    for t in separable(n):
        tops += 1
        P = patterns(t)
        # D[s] is max(2, largest disconnected-subinterval rank).
        D = defaultdict(lambda: 2)
        R = defaultdict(set)
        for v in P:
            for u in disconnected_bottoms(v):
                r = len(v)-len(u)
                R[u].add(r)
                for s in down(u):
                    D[s] = max(D[s],r)
        for p, occs in P.items():
            intervals += 1
            safe += D[p] == 2
            found = set()
            for a,b in combinations(occs,2):
                g = implication_scc(p,t,a,b)
                h = tree_blocks(p,t,a,b)
                assert g == h, (p,t,a,b,g,h)
                assert max(map(len,g),default=0) <= D[p], (p,t,a,b,g,D[p])
                ranks = {len(c) for c in g if len(c) >= 3}
                if ranks:
                    w = standardize([t[i] for i in sorted(set(a)|set(b))])
                    local = {len(v)-len(p) for v in down(w) if p in disconnected_bottoms(v)}
                    assert ranks <= local, (p,t,a,b,ranks,local)
                    witnesses += 1
                found |= ranks
                pairs += 1
            assert found == R[p], (p,t,found,R[p])
    print(f'n={n} tops={tops} intervals={intervals} safe={safe} pairs={pairs} large_switch_pairs={witnesses} PASS',flush=True)


if __name__ == '__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--maxn',type=int,default=7)
    for n in range(1,ap.parse_args().maxn+1):
        census(n)
