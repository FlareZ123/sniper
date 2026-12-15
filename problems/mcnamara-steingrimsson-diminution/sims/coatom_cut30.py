#!/usr/bin/env python3
"""Independent exact small-order checks of literal deletion graphs.

D uses actual proper-poset connectivity (not duplicate-block recognition).
K uses the literal two-position-deletion graph, not the coatom quotient.
"""
from functools import lru_cache
from itertools import combinations
import argparse

@lru_cache(None)
def sep(n):
    if n == 1:
        return ((1,),)
    out = set()
    for i in range(1, n):
        for a in sep(i):
            for b in sep(n-i):
                out.add(a + tuple(x+i for x in b))
                out.add(tuple(x+n-i for x in a) + b)
    return tuple(sorted(out))

@lru_cache(None)
def std(a):
    d = {v: i+1 for i, v in enumerate(sorted(a))}
    return tuple(d[v] for v in a)

@lru_cache(None)
def occurrences(t):
    n = len(t)
    out = {}
    for keep in range(1, 1 << n):
        p = std(tuple(t[i] for i in range(n) if keep >> i & 1))
        out.setdefault(p, []).append(((1 << n)-1) ^ keep)
    return out

def proper_connected(x, t):
    # All proper elements lie under at least one coatom; two coatom cones
    # meet iff they share a pattern strictly above x. This is the actual
    # comparability graph connectivity, without a rank-two restriction.
    cones = []
    for c in occurrences(t):
        if len(c) != len(t)-1 or x not in occurrences(c):
            continue
        cones.append({z for z in occurrences(c)
                      if len(z) > len(x) and x in occurrences(z)})
    assert cones
    seen = set(cones[0]); remaining = cones[1:]
    while remaining:
        hit = next((i for i, cone in enumerate(remaining) if cone & seen), None)
        if hit is None:
            return False
        seen |= remaining.pop(hit)
    return True

def literal_graph(t, x):
    adj = [0] * len(t)
    for omit in occurrences(t)[x]:
        for i in range(len(t)):
            if omit >> i & 1:
                adj[i] |= omit
    return adj

def reachable(adj, mask, start):
    seen = 1 << start
    frontier = seen
    d = 0
    while frontier:
        nxt = 0
        while frontier:
            b = frontier & -frontier
            frontier ^= b
            nxt |= adj[b.bit_length()-1]
        frontier = nxt & mask & ~seen
        if frontier:
            d += 1
        seen |= frontier
    return seen, d

def cut_size(adj):
    vertices = [i for i, a in enumerate(adj) if a]
    U = sum(1 << i for i in vertices)
    for k in range(len(vertices)-1):
        for cut in combinations(vertices, k):
            left = U ^ sum(1 << i for i in cut)
            if reachable(adj, left, (left & -left).bit_length()-1)[0] != left:
                return k
    return len(vertices)-1

def verify(maxn):
    D, K = {}, {}
    cases = cuts = 0
    for n in range(1, maxn+1):
        count = 0
        for t in sep(n):
            ps = occurrences(t)
            d = {s: 2 for s in ps}
            k = d.copy()
            for u in ps:
                if u == t:
                    continue
                for s in D[u]:
                    d[s] = max(d[s], D[u][s])
                    k[s] = max(k[s], K[u][s])
            # Include every upper-t disconnected subinterval, and every
            # literal graph connectivity defect with upper t.
            for x in ps:
                r = n-len(x)
                if r < 3:
                    continue
                adj = literal_graph(t, x)
                conn = proper_connected(x, t)
                kap = cut_size(adj)
                if not conn:
                    for s in occurrences(x):
                        d[s] = max(d[s], r)
                for s in occurrences(x):
                    k[s] = max(k[s], r-kap)
                cases += 1; count += 1
            assert d == k, (t,d,k)
            D[t], K[t] = d, k
            for x in ps:
                m = len(x); r = n-m
                if r <= d[x]:
                    continue
                adj = literal_graph(t, x)
                U = sum(1 << i for i,a in enumerate(adj) if a)
                vertices = [i for i,a in enumerate(adj) if a]
                for c in range(r-d[x]):
                    q = r-c
                    for cut in combinations(vertices,c):
                        left = U ^ sum(1 << i for i in cut)
                        diameter = 0
                        for i in vertices:
                            if left >> i & 1:
                                seen, dist = reachable(adj,left,i)
                                assert seen == left, (x,t,cut)
                                diameter = max(diameter,dist)
                        assert n-c >= diameter+1+(q-2)*((diameter+1)//2)
                        assert diameter <= m
                        cuts += 1
        print(f'n={n}: separable tops={len(sep(n))}, rank>=3 intervals={count}', flush=True)
    print(f'PASS: exact D=K on all intervals through n={maxn}; '
          f'{cases} rank>=3 literal graphs; {cuts} cut/diameter checks', flush=True)


def examples():
    t=(2,1,4,3,5); x=(2,1)
    c=std(t[1:]); e=std(t[:2]+t[3:])
    z=(2,1,3)
    assert c != e and z in occurrences(c) and z in occurrences(e)
    assert x in occurrences(z) and x not in occurrences(std((1,3,5)))
    for D in range(2,7):
        for r in range(D+1,D+5):
            a=tuple(range(D,0,-1))
            t=a+tuple(v+D for v in a)+tuple(range(2*D+1,D+r+1))
            # Exactly two occurrences of descending D, with the two omission
            # cliques intersecting in the r-D trailing singleton positions.
            assert len(occurrences(t)[a])==2
            # The sharp cut is the trailing singleton positions; for the
            # lower bound use their universal adjacency in the literal graph.
            adj=literal_graph(t,a); U=(1<<len(t))-1
            assert all(adj[i]==U for i in range(2*D,len(t)))
            assert cut_size(adj)==r-D
    print('PASS: reverse coatom implication counterexample and 20 sharp cut families')

if __name__ == '__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=7)
    args=p.parse_args();examples();verify(args.maxn)
