#!/usr/bin/env python3
"""Sharp 2k-1 lift of a vertex-separating path family to its line graph."""
from itertools import combinations
import random


def edge(u, v):
    return (u, v) if u < v else (v, u)


def pair_code(a, b):
    """Encode an unordered pair of distinct equal-length binary words."""
    assert len(a) == len(b) and a != b and len(a) >= 1
    a, b = sorted((tuple(a), tuple(b)))
    k = len(a)
    if a[:-1] == b[:-1]:
        return tuple(v for i in range(k - 1) for v in (a[i], b[i])) + (1,)
    j = next(i for i in range(k - 1) if a[i] != b[i])
    pairs = [(a[i], b[i]) for i in range(k - 1)]
    assert pairs[j] == (0, 1)
    pairs[j] = (1, 0) if a[-1] else (0, 1)
    return tuple(v for q in pairs for v in q) + (b[-1],)


def decode(code):
    assert len(code) % 2 == 1
    k = (len(code) + 1) // 2
    pairs = [tuple(code[2*i:2*i+2]) for i in range(k-1)]
    j = next((i for i, (x, y) in enumerate(pairs) if x != y), None)
    if j is None:
        assert code[-1] == 1
        low, high = 0, 1
    else:
        low, high = pairs[j][0], code[-1]
        pairs[j] = (0, 1)
    return tuple(x for x, _ in pairs) + (low,), tuple(y for _, y in pairs) + (high,)


def lift_one(P, selected):
    """A path in L(G) for any selected edge set containing the backbone.

    Return original edges (vertices of L(G)) in their path order.
    """
    pos = {v: i for i, v in enumerate(P)}
    backbone = [edge(u, v) for u, v in zip(P, P[1:])]
    B = set(backbone)
    assert B <= selected
    groups = [[] for _ in P]
    for e in sorted(selected - B):
        i = min(pos[v] for v in e if v in pos)
        groups[i].append(e)
    out = []
    for i, group in enumerate(groups):
        out.extend(group)
        if i < len(backbone):
            out.append(backbone[i])
    assert len(out) == len(selected) and set(out) == selected
    assert all(set(a) & set(b) for a, b in zip(out, out[1:]))
    return out


def lift(vertices, edges, paths):
    """Input integer-labeled simple graph and a weak separating family."""
    V = list(vertices)
    E = set(edge(u,v) for u,v in edges)
    k = len(paths)
    if not E:
        return []
    assert k >= 1
    Psets = [set(p) for p in paths]
    assert all(len(p) == len(S) and p for p,S in zip(paths,Psets))
    assert all(edge(u,v) in E for p in paths for u,v in zip(p,p[1:]))
    labels = {v: tuple(int(v in S) for S in Psets) for v in V}
    assert len(set(labels.values())) == len(V)
    cols = [set() for _ in range(2*k-1)]
    for e in E:
        code = pair_code(*(labels[v] for v in e))
        assert any(code)
        for j, b in enumerate(code):
            if b:
                cols[j].add(e)
    out = []
    for j,S in enumerate(cols):
        p = lift_one(paths[j//2], S)
        if p:
            if not any(set(q)==S for q in out):
                out.append(p)
    verify(E, out)
    return out


def verify(E, paths):
    sig = {e:0 for e in E}
    for j,p in enumerate(paths):
        assert len(p)==len(set(p)) and p
        assert all(e in E for e in p)
        assert all(set(a)&set(b) for a,b in zip(p,p[1:]))
        for e in p:
            sig[e] |= 1<<j
    assert len(set(sig.values()))==len(E)
    assert 0 not in sig.values()


def diagnostic():
    import networkx as nx
    n_pairs=0
    for k in range(1,10):
        words=[tuple((v>>i)&1 for i in range(k)) for v in range(1<<k)]
        used=set()
        for a,b in combinations(words,2):
            c=pair_code(a,b)
            assert c not in used and decode(c)==tuple(sorted((a,b))) and any(c)
            used.add(c)
            # Every column allowed for any edge incident to its original path;
            # every backbone edge mandatory (common bit one).
            for i,x in enumerate(c):
                p,q=a[i//2],b[i//2]
                assert not x or p or q
                assert x or not(p and q)
            n_pairs+=1
    rng=random.Random(20261201)
    cases=0
    for g in nx.graph_atlas_g():
        if not len(g):
            continue
        E=set(edge(u,v) for u,v in g.edges)
        P=[]
        V=list(g)
        # Random simple paths plus only necessary singleton completion.
        for _ in range(8):
            p=[rng.choice(V)]
            while rng.random()<0.8:
                cand=list(set(g[p[-1]])-set(p))
                if not cand:
                    break
                p.append(rng.choice(cand))
            if not any(set(q)==set(p) for q in P):
                P.append(p)
        seen=set()
        for v in V:
            s=tuple(v in p for p in P)
            if s in seen:
                P.append([v])
                seen={tuple(w in p for p in P) for w in V[:V.index(v)+1]}
            else:
                seen.add(s)
        out=lift(V,E,P)
        assert len(out)<=max(0,2*len(P)-1)
        cases+=1
    for k in range(2,7):
        n=1<<k
        V=list(range(n)); E=set(combinations(V,2))
        P=[[v for v in V if v>>i&1] for i in range(k)]
        out=lift(V,E,P)
        assert len(out)==2*k-1
    print(f'PASS: {n_pairs} unordered code pairs; {cases} atlas lifts; 5 sharp complete-graph instances')


if __name__=='__main__':
    diagnostic()
