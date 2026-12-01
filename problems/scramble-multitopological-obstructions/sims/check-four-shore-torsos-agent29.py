#!/usr/bin/env python3
"""Finite diagnostics for the terminal-four 3-edge-component reduction.
Run with Python 3 and NetworkX 3.6.1. Not an exhaustive proof of minimality.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
import networkx as nx

SEED = 20261201
rng = random.Random(SEED)
counts = Counter()


def boundary(edges, U):
    return [i for i, (a, b) in enumerate(edges) if (a in U) != (b in U)]


def parts(V):
    V = sorted(V)
    for mask in range(1, (1 << len(V)) - 1):
        yield frozenset(V[j] for j in range(len(V)) if (mask >> j) & 1)


def crosses(U, W, V):
    return bool(U & W and U-W and W-U and V-(U|W))


def add_arc(N, u, v, c):
    N.add_edge(u, v, capacity=N.get_edge_data(u, v, {}).get('capacity', 0) + c)


def channels_flow(C, real, groups, left):
    N = nx.DiGraph()
    s, t = 's', 't'
    N.add_nodes_from([s, t, *C])
    for u, v in real:
        add_arc(N, u, v, 1)
        add_arc(N, v, u, 1)
    channels = [0, 0]
    for gi, (mask, gates, R) in enumerate(groups):
        assert mask <= left or mask.isdisjoint(left)
        side = 0 if mask <= left else 1
        choices = [tuple(set(gates))] if len(mask) == 1 else [(g,) for g in gates]
        assert len(choices) == len(mask)
        for k, gs in enumerate(choices):
            c = ('channel', gi, k)
            channels[side] += 1
            if side == 0:
                add_arc(N, s, c, 2)
                for g in gs: add_arc(N, c, g, 3)
            else:
                add_arc(N, c, t, 2)
                for g in gs: add_arc(N, g, c, 3)
    assert channels == [2, 2]
    assert nx.maximum_flow_value(N, s, t) >= 3
    counts['pair_channel_flows'] += 1


def check(n, edges, stubs):
    V = frozenset(range(n))
    cut = {U: len(boundary(edges, U)) for U in parts(V)}
    if not cut or min(cut.values()) < 2: return
    gcut = {U: c + sum(p in U for p in stubs) for U, c in cut.items()}
    if min(gcut.values(), default=4) < 3: return
    S = {v for v in V if all(c >= 4 for U, c in gcut.items() if v in U)}
    if not S: return
    counts['instances'] += 1
    two = [U for U,c in cut.items() if c == 2]
    classes = defaultdict(set)
    for v in V:
        classes[tuple(v in U for U in two)].add(v)
    single = [U for U in two if sum(p in U for p in stubs) == 1]
    assert all(not (U & S) for U in single)
    single_union = set().union(*single)
    pair = [U for U in two if sum(p in U for p in stubs) == 2 and stubs[0] in U]
    assert all({i for i,p in enumerate(stubs) if p in U} == {i for i,p in enumerate(stubs) if p in pair[0]} for U in pair)
    pair.sort(key=len)
    assert all(U < W for U,W in zip(pair,pair[1:]))
    gaps = [W-U for U,W in zip([frozenset(), *pair],[*pair,V])]
    assert all(g for g in gaps)
    assert all(len(boundary(edges,g)) + sum(p in g for p in stubs) == 4 for g in gaps)
    counts['internal_pair_gaps'] += max(0,len(gaps)-2)
    for i, gap in enumerate(gaps):
        if not (gap & S): continue
        containing = [C for C in classes.values() if C & gap & S]
        assert len(containing) == 1
        assert containing[0] <= gap
        assert gap-containing[0] <= single_union
        if 0 < i < len(gaps)-1:
            assert containing[0] == gap
    for C0 in classes.values():
        if not C0 & S: continue
        C = frozenset(C0)
        counts['S_classes'] += 1
        real = [(a,b) for a,b in edges if a in C and b in C]
        sub = nx.Graph()
        sub.add_nodes_from(V-C)
        sub.add_edges_from((a,b) for a,b in edges if a not in C and b not in C)
        groups = []
        virtual = []
        for R0 in nx.connected_components(sub):
            R = frozenset(R0)
            gate_edges = [(a,b) if a in C else (b,a) for a,b in edges if ((a in R) != (b in R))]
            assert len(gate_edges) == 2 and all(a in C and b in R for a,b in gate_edges)
            gates = tuple(a for a,b in gate_edges)
            mask = frozenset(i for i,p in enumerate(stubs) if p in R)
            assert 1 <= len(mask) <= 2
            for U in parts(R):
                c = len(boundary([(a,b) for a,b in edges if a in R and b in R], U))
                c += sum(b in U for a,b in gate_edges)
                c += sum(stubs[i] not in U for i in mask)
                assert c >= len(mask)
            groups.append((mask,gates,R))
            virtual.append(gates)
            counts['exterior_groups'] += 1
        for i,p in enumerate(stubs):
            if p in C: groups.append((frozenset([i]),(p,),frozenset()))
        assert sum(len(g[0]) for g in groups) == 4
        GATES = set(g for _,gs,_ in groups for g in gs)
        assert len(GATES) <= 8
        H = real + virtual
        hc = {U: len(boundary(H,U)) for U in parts(C)}
        assert all(c >= 3 for c in hc.values())
        for U,c in cut.items():
            T = U & C
            if not T or T == C: continue
            assert c >= hc[T]
            if c == 3:
                assert hc[T] == 3
                for mask,gs,R in groups:
                    if R and (all(g in T for g in gs) or all(g not in T for g in gs)):
                        assert (R <= U) if gs[0] in T else not (R & U)
                counts['tight_lifts'] += 1
        mc = [U for U,c in hc.items() if c == 3]
        assert all(not crosses(U,W,C) for U,W in combinations(mc,2))
        for f,(a,b) in enumerate(virtual):
            if a == b: continue
            fam = defaultdict(list)
            for U in mc:
                if a in U and b not in U: fam[frozenset(U & GATES)].append(U)
            for us in fam.values():
                us.sort(key=len)
                assert all(U<W for U,W in zip(us,us[1:]))
                for U,W in combinations(us,2):
                    assert not ((W-U)&GATES)
                    assert len(boundary(edges,W-U)) == 4
                    counts['virtual_bypass_pairs'] += 1
                if len(us) >= 3:
                    layers = [W-U for U,W in zip(us,us[1:])]
                    outside = V-set().union(*layers)
                    rings = [*layers, outside]
                    ix = {v:i for i,L in enumerate(rings) for v in L}
                    seams = Counter(tuple(sorted((ix[a],ix[b]))) for a,b in edges if ix[a]!=ix[b])
                    r = len(rings)
                    assert seams == Counter({tuple(sorted((i,(i+1)%r))):2 for i in range(r)})
                    counts['virtual_bypass_rings'] += 1
        ordinary = defaultdict(list)
        for U in mc:
            if any((a in U)!=(b in U) for a,b in virtual): continue
            mask = frozenset(i for ids,gs,_ in groups if gs[0] in U for i in ids)
            if 0 < len(mask) < 4: ordinary[mask].append(U)
        for mask,us in ordinary.items():
            us.sort(key=len)
            assert all(U<W for U,W in zip(us,us[1:]))
            I = us[-1]-us[0]
            assert not I&GATES
            for other,vs in ordinary.items():
                if other == mask or other == frozenset(range(4))-mask: continue
                assert all(not (I & W) or I <= W for W in vs)
            if len(mask)==2 and 0 in mask:
                channels_flow(C, real, groups, mask)
                counts['pair_interval_atoms'] += max(0,len(us)-1)
        if len(GATES)<=2: counts['small_gate_classes'] += 1


def main():
    for G in nx.graph_atlas_g():
        n = len(G)
        if n < 3 or not nx.is_connected(G): continue
        for j in range(5):
            stubs = rng.choices(range(n), k=4) if j%2==0 else (rng.sample(range(n),4) if n>=4 else rng.choices(range(n),k=4))
            check(n,list(G.edges()),stubs)
    for _ in range(3000):
        n=rng.randrange(3,10)
        E=[(i,(i+1)%n) for i in range(n)]
        for _ in range(rng.randrange(n+1)):
            a,b=rng.sample(range(n),2); E.append((a,b))
        check(n,E,rng.choices(range(n),k=4))
    for length in range(2,9):
        n=length+2
        E=[(i,i+1) for i in range(1,length) for _ in range(2)]
        E += [(1,length),(0,1),(0,1),(length,length+1),(length,length+1)]
        check(n,E,[0,0,length+1,length+1])
    print('PASS seed='+str(SEED)+' '+' '.join(f'{k}={v}' for k,v in sorted(counts.items())))

if __name__ == '__main__': main()
