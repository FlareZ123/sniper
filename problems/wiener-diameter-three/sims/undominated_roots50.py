"""Exact diagnostics for the private-root-cover diameter-three theorem.
Python 3 + networkx. The theorem is analytic, not inferred from these tests.
"""
from collections import Counter
from itertools import combinations
from math import comb
import random
import networkx as nx


def B(c, n):
    q, r = divmod(n, c)
    return c * comb(q, 2) + r * q


def D(c, n):
    return c * (n - 1) + B(c, n)


def cover(x, Bv, T, G):
    v = sorted(set(G[x]) & Bv)
    mask = {b: set(G[b]) & T for b in v}
    for k in range(1, len(T) + 1):
        for F in combinations(v, k):
            if set().union(*(mask[b] for b in F)) == T:
                return F
    raise AssertionError('missing cover')


def check(G, counts):
    n = len(G)
    if n < 4 or not nx.is_connected(G):
        return
    dist = dict(nx.all_pairs_shortest_path_length(G))
    if max(max(row.values()) for row in dist.values()) != 3:
        return
    leaves = {v for v in G if G.degree(v) == 1}
    T = {next(iter(G[v])) for v in leaves}
    c = len(T)
    if not c:
        return
    Bv = {v for v in G if v not in leaves | T and set(G[v]) & T}
    R = set(G) - leaves - T - Bv
    r = len(R)
    if r > c:
        return
    delta = sum(3 - dist[u][v] for u, v in combinations(G, 2))
    assert delta >= min(D(j, n) for j in range(2, n // 2 + 1))
    counts['checked'] += 1
    if not r:
        counts['dominating'] += 1
        return
    x0, F = min(((x, cover(x, Bv, T, G)) for x in R), key=lambda xF: len(xF[1]))
    k = len(F)
    counts['k='+str(k)] += 1
    private = {b: min((set(G[b]) & T) - set().union(*(set(G[z]) & T for z in F if z != b))) for b in F}
    assert len(set(private.values())) == k
    order = list(private.values()) + sorted(T - set(private.values()))
    f = {v: next(t for t in order if t in G[v]) for v in Bv | leaves}
    f.update({t: t for t in T})
    assert all(f[b] == private[b] for b in F)
    groups = {t: {v for v in f if f[v] == t} for t in T}
    s = {t: len(groups[t]) for t in T}
    H = nx.Graph()
    H.add_nodes_from(f)
    H.add_edges_from(combinations(T, 2))
    H.add_edges_from((v, f[v]) for v in Bv | leaves)
    dh = dict(nx.all_pairs_shortest_path_length(H))
    base = c * (n-r-1) + sum(comb(z, 2) for z in s.values())
    assert base == sum(3-dh[u][v] for u,v in combinations(H, 2))
    seen = set()
    for t in order[k:]:
        b = next(b for b in F if t in G[b])
        for v in groups[t]:
            pair = frozenset((b, v))
            assert pair not in seen and dh[b][v] - dist[b][v] >= 1
            seen.add(pair)
    for b, z in combinations(F, 2):
        pair = frozenset((b, z))
        assert pair not in seen and dh[b][z] - dist[b][z] >= 1
        seen.add(pair)
    l = c-k
    rb = sum(1 for x in R for b in G[x] if b in Bv)
    rr = sum(3-dist[x][y] for x,y in combinations(R,2))
    assert rb >= r*k
    surplus = delta - base - c*r - 2*r*k - sum(s[t] for t in order[k:])
    assert surplus >= comb(k,2) + 2*(rb-r*k) + rr
    assert delta >= c*(n-1)+B(c,n-r+l)+2*r*k+surplus
    if l >= r:
        assert delta >= D(c,n)
        counts['virtual_only'] += 1
    else:
        a = r-l
        assert surplus >= a and r*k >= c*a
        Fnum = c*(n-1)+B(c,n-a)+(2*c+1)*a
        assert delta >= Fnum
        if n <= 2*c*(c+1) and c >= 2:
            assert Fnum >= D(c,n)
        else:
            assert Fnum >= D(c+1,n)
        counts['extra_surplus'] += 1


def instance(rng, c, r, k, separate, nleaf):
    """All designated R vertices cover all roots through k witnesses.
    Partition witnesses among R groups; cross-connect disjoint groups.
    """
    G=nx.complete_graph(c)
    def add():
        v=len(G); G.add_node(v); return v
    for t in range(c):
        G.add_edge(t,add())
    for _ in range(max(0,nleaf-c)):
        G.add_edge(rng.randrange(c),add())
    groups = r if separate else 1
    witnesses=[]
    for _ in range(groups):
        roots=list(range(c)); rng.shuffle(roots)
        W=[add() for _ in range(k)]
        for i,t in enumerate(roots): G.add_edge(t,W[i%k])
        # For k=1 and singleton R groups use a second singleton witness
        # so the designated R vertices are genuinely nonpendant.
        if k==1:
            z=add(); G.add_edge(z,rng.randrange(c)); W.append(z)
        witnesses.append(W)
    for W,V in combinations(witnesses,2): G.add_edge(W[0],V[0])
    for i in range(r):
        x=add(); W=witnesses[i if separate else 0]
        for b in W: G.add_edge(x,b)
    # Add arbitrary dominated core vertices, nonempty root neighborhoods.
    for _ in range(rng.randrange(0,5)):
        v=add()
        for t in rng.sample(range(c),rng.randrange(1,c+1)): G.add_edge(v,t)
        if G.degree(v)==1: G.add_edge(v,witnesses[0][0])
    return G


def main():
    rng=random.Random(20261209)
    counts=Counter()
    for G in nx.graph_atlas_g(): check(G,counts)
    for c in range(1,8):
        for r in range(1,c+1):
            for k in range(1,c+1):
                for separate in [False, True]:
                    for nleaf in [c, c*3, 2*c*(c+1), 2*c*(c+1)+7]:
                        check(instance(rng,c,r,k,separate,nleaf),counts)
    arithmetic=0
    for c in range(1,51):
        n0=2*c*(c+1)
        assert D(c,n0)-D(c+1,n0)==1
        for a in range(1,c+1):
            for n in range(max(2*c,n0-3*c),n0+3*c+10):
                F=c*(n-1)+B(c,n-a)+(2*c+1)*a
                assert F >= (D(c,n) if n<=n0 else D(c+1,n))
                arithmetic+=1
    print(dict(sorted(counts.items())), 'arithmetic=',arithmetic)

if __name__=='__main__': main()
