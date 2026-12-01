#!/usr/bin/env python3
"""Exhaustive small-graph checks for atomic cheap-cut flips and port surplus.
Requires Python 3 and NetworkX. Deterministic seed; not a proof.
"""
import argparse
import itertools
import random
from collections import defaultdict
import networkx as nx


def subsets(mask):
    s = mask
    while True:
        yield s
        if not s:
            break
        s = (s - 1) & mask


def bits(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


def graphdata(g):
    n = len(g)
    allv = (1 << n) - 1
    edges = [(1 << a, 1 << b, g[a][b].get('weight', 1)) for a, b in g.edges()]
    support = [a | b for a, b, _ in edges]
    delta = []
    caps = []
    for s in range(allv + 1):
        de = sum(1 << i for i, (a, b, _) in enumerate(edges) if bool(s & a) != bool(s & b))
        delta.append(de)
        caps.append(sum(edges[i][2] for i in bits(de)))
    covers = [sum(1 << i for i, e in enumerate(support) if e & s) for s in range(allv + 1)]
    coverorder = sorted(range(allv + 1), key=int.bit_count)
    cache = {0: 0}
    def tau(e):
        if e not in cache:
            cache[e] = next(s.bit_count() for s in coverorder if covers[s] & e == e)
        return cache[e]
    comps = []
    for s in range(allv + 1):
        comps.append([sum(1 << i for i in c) for c in nx.connected_components(g.subgraph(bits(s)))])
    return n, allv, edges, delta, caps, tau, comps


def oracle(cheap, allv, h, comps, q):
    # Each candidate egg is a whole component of G-H, enlarged without harm.
    # A component induces a partial orientation: any cheap shore containing it
    # must be allowed, and its complement forbidden. Backtrack compatible
    # component choices, one per deletion of h-1 vertices.
    pairs = [s for s in cheap if s < (allv ^ s)]
    em = {}
    def literal(e):
        if e not in em:
            a = b = 0
            for i, s in enumerate(pairs):
                if e & s == e:
                    a |= 1 << i
                elif not e & s:
                    b |= 1 << i
            em[e] = (a, b)
        return em[e]
    clauses = []
    for hset in range(allv + 1):
        if hset.bit_count() != h - 1:
            continue
        choices = sorted(set(literal(e) for e in comps[allv ^ hset] if e & q))
        if not choices:
            return None
        clauses.append(choices)
    memo = set()
    def rec(a, b):
        if (a, b) in memo:
            return None
        memo.add((a, b))
        best = None
        for clause in clauses:
            if any(x & a == x and y & b == y for x, y in clause):
                continue
            choices = [(x, y) for x, y in clause if not ((x & b) or (y & a))]
            if not choices:
                return None
            if best is None or len(choices) < len(best):
                best = choices
        if best is None:
            assert (a | b) == (1 << len(pairs)) - 1
            return {s: bool(a >> i & 1) for i, s in enumerate(pairs)} | {allv ^ s: bool(b >> i & 1) for i, s in enumerate(pairs)}
        for x, y in best:
            ans = rec(a | x, b | y)
            if ans is not None:
                return ans
        return None
    return rec(0, 0)


def test(g, rng, stats):
    n, allv, edges, delta, caps, tau, comps = graphdata(g)
    for r in range(2, min(n, 5) + 1):
        cheap = [s for s in range(allv + 1) if caps[s] < r]
        ch = set(cheap)
        atoms = []
        for i, s in enumerate(cheap):
            for t in cheap[i + 1:]:
                d = s ^ t
                if any((s ^ w) in ch for w in subsets(d) if w and w != d):
                    continue
                assert s & t == s  # numeric s<t; atomic nesting
                assert len(comps[d]) == 1
                o = allv ^ t
                outer = delta[s] & delta[t]
                cross = delta[d] | outer
                assert outer == sum(1 << i for i, (a, b, _) in enumerate(edges) if (s & a and o & b) or (s & b and o & a))
                for w in subsets(d):
                    if w and w != d:
                        internal = sum(v for a, b, v in edges if ((w & a and (d ^ w) & b) or (w & b and (d ^ w) & a)))
                        assert 2 * internal >= 2*r - caps[s] - caps[t]
                atoms.append((s, t, d, tau(cross), tau(outer)))
        stats['atoms'] += len(atoms)
        # Compare minimum transversals with orientations returned by the oracle.
        for h in range(r, min(n, r+1)+1):
            qs = [q for q in range(allv+1) if q.bit_count() == h]
            if len(qs)>8:
                qs = rng.sample(qs, 8)
            for q in qs:
                if any(min((s&q).bit_count(), (q&~s).bit_count()) > tau(delta[s]) for s in cheap):
                    continue
                stats['admissible_q'] += 1
                danger = []
                for s,t,d,cov,extcov in atoms:
                    if d & q or cov < h:
                        continue
                    qsiz = (s&q).bit_count()
                    if (qsiz <= tau(delta[s]) and h-qsiz <= tau(delta[t])) or (h-qsiz <= tau(delta[s]) and qsiz <= tau(delta[t])):
                        danger.append(d)
                z = next(z for z in sorted(subsets(allv^q), key=int.bit_count) if all(z & d for d in danger))
                stats['danger'] += len(danger)
                stats['max_z'] = max(stats['max_z'], z.bit_count())
                orient = oracle(cheap,allv,h,comps,q)
                if orient is None:
                    stats['no_q'] += 1
                    if danger:
                        stats['no_q_danger'] += 1
                        if len(danger)>stats['max_no_danger']:
                            stats['max_no_danger']=len(danger)
                            stats['example_no_danger']=(n,h,r,bits(q),[(bits(a)[0],bits(b)[0],w) for a,b,w in edges], list(map(bits,danger)))
                    continue
                stats['yes_q'] += 1
                traces = {}
                for s in cheap:
                    f=orient[s]
                    key=s&(q|z)
                    assert traces.setdefault(key,f) == f
                    forbidden = allv ^ s if f else s
                    assert (q&forbidden).bit_count() <= tau(delta[s])
                for s,t,d,cov,extcov in atoms:
                    if orient[s] != orient[t]:
                        stats['pivots']+=1
                        assert orient[t] and not orient[s]
                        assert d.bit_count()+extcov >= h
                        if not d&q:
                            assert d in danger
                        if caps[s]==caps[t] and not d&q:
                            m = (caps[s] - sum(edges[i][2] for i in bits(delta[s]&delta[t])))
                            assert tau(delta[d])-m >= h-caps[s]
        stats['thresholds'] += 1
    stats['graphs'] += 1


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--atlas-max',type=int,default=5);ap.add_argument('--random',type=int,default=100);args=ap.parse_args()
    rng=random.Random(29012026); stats=defaultdict(int)
    for g in nx.graph_atlas_g():
        if 2<=len(g)<=args.atlas_max and nx.is_connected(g):
            test(g,rng,stats)
    for _ in range(args.random):
        n=rng.randrange(3,8);g=nx.Graph();g.add_nodes_from(range(n))
        for a,b in itertools.combinations(range(n),2):
            if rng.random()<.4:g.add_edge(a,b,weight=rng.choice([1,1,1,2,3]))
        if nx.is_connected(g):test(g,rng,stats)
    print(dict(stats))


if __name__=='__main__':main()
