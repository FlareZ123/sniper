#!/usr/bin/env python3
"""Exact phase-packing regression for nine_block_agent18.md (Python 3 + NetworkX)."""
import itertools
import random
from fractions import Fraction
import networkx as nx

SEED = 18116307
rng = random.Random(SEED)


def make_host(spec):
    g, blocks, cycles, x = nx.Graph(), [], [], set()
    for lengths, cycle in spec:
        start = len(x)
        vertices = list(range(start, start+sum(lengths)))
        x.update(vertices)
        g.add_nodes_from(vertices)
        g.add_edges_from(zip(vertices, vertices[1:]))
        if cycle:
            g.add_edge(vertices[-1], vertices[0])
        i = 0
        for length in lengths:
            blocks.append(vertices[i:i+length])
            i += length
        if cycle and len(lengths) == 1:
            assert lengths == [9]
            cycles.append(len(blocks)-1)
    return g, x, blocks, cycles


def add_center(g, neighbors):
    # A new star creates a short cycle iff two leaves already have distance <=5.
    for a,b in itertools.combinations(neighbors, 2):
        if nx.has_path(g,a,b) and nx.shortest_path_length(g,a,b) <= 5:
            return False
    j = ('c', len(g))
    g.add_edges_from((j, v) for v in neighbors)
    if not nx.check_planarity(g)[0]:
        g.remove_node(j)
        return False
    return True


def check(g, x, blocks, single_cycles):
    n = len(x)
    assert n >= 5 and nx.check_planarity(g)[0]
    for edge in list(g.edges):
        a,b = edge
        g.remove_edge(a,b)
        assert not nx.has_path(g,a,b) or nx.shortest_path_length(g,a,b) >= 7
        g.add_edge(a,b)
    ext = [j for j in g if j not in x]
    pos = {v:(i,k) for i,bl in enumerate(blocks) for k,v in enumerate(bl)}
    assert set(pos) == x
    bad = [0]*len(blocks)
    cross = diff = double_inc = 0
    for j in ext:
        ns = list(g[j])
        assert len(ns) >= 2 and set(ns) <= x
        loc = {pos[v][0] for v in ns}
        if len(loc) > 1:
            cross += 1
            if len(loc) < len(ns):
                double_inc += 1
        else:
            assert len(ns) == 2
            i = loc.pop()
            if pos[ns[0]][1]%3 == pos[ns[1]][1]%3:
                bad[i] += 1
            else:
                diff += 1
    eta = bad.count(2)
    ell = bad.count(1)
    assert max(bad) <= 2
    for i,b in enumerate(bad):
        if b == 2:
            assert len(blocks[i]) == 9 and i not in single_cycles
            pairs = []
            for j in ext:
                local = sorted(pos[v][1] for v in g[j] if pos[v][0] == i)
                if len(local) == 2:
                    pairs.append(local)
            assert sorted(pairs) == [[0,6],[2,8]]
    U = len(blocks)
    beta = sum(len(bl) >= 7 and i not in single_cycles for i,bl in enumerate(blocks))
    gx = g.subgraph(x)
    c = sum(gx.subgraph(comp).number_of_edges() == len(comp)-1
            for comp in nx.connected_components(gx))
    B = sum(pos[a][0] != pos[b][0] for a,b in gx.edges)
    assert B == U-c-len(single_cycles)
    D = sum(3*g.degree(j)-4 for j in ext)
    assert D <= n+3*c-8
    bound = Fraction(2*n-3*U+3*len(single_cycles)-ell+eta+cross+2*diff+8,9)
    rawbound = Fraction(n,3)-Fraction(B,3)-Fraction(D,9)+Fraction(-ell+eta+cross+2*diff,9)
    coarse = Fraction(2*n-3*U-beta+3*len(single_cycles)+8,9)
    assert rawbound >= bound >= coarse
    # Precompute all marked-only conflicts, independently from block arguments.
    mconf = [(a,b) for a,b in itertools.combinations(sorted(x),2)
             if nx.has_path(gx,a,b) and nx.shortest_path_length(gx,a,b) <= 2]
    # Exhaustive phase assignments for each model, exact average deletion budget.
    total_selected = total_loss = total_packed = cases = 0
    for phases in itertools.product(range(3), repeat=U):
        selected = {v for v,(i,k) in pos.items()
                    if k%3 == (2-phases[i] if bad[i]==2 and k>=6 else phases[i])}
        deleted = set()
        m_loss = 0
        for a,b in mconf:
            if a in selected and b in selected:
                m_loss += 1
                deleted.add(b)
        e_loss = 0
        for j in ext:
            ns = sorted(selected & set(g[j]))
            e_loss += max(0,len(ns)-1)
            deleted.update(ns[1:])
        packed = selected-deleted
        assert all(not nx.has_path(g,a,b) or nx.shortest_path_length(g,a,b)>=3
                   for a,b in itertools.combinations(packed,2))
        total_selected += len(selected)
        total_loss += m_loss+e_loss
        total_packed += len(packed)
        cases += 1
    assert Fraction(total_selected,cases) == Fraction(n,3)
    assert Fraction(total_selected-total_loss,cases) >= rawbound
    assert Fraction(total_packed,cases) >= rawbound
    return cases,eta,double_inc,cross,diff,ell


def main():
    tests = []
    # Explicit double-bad block plus a long path and high-rank cross-block centers.
    for spec, special in [
        ([([9],False)], [[0,6],[2,8]]),
        ([([9,6],False)], [[0,6],[2,8],[1,12]]),
        ([([9],False),([6],False),([6],False)], [[0,6,9,15]]),
        ([([8],False)], [[0,7]]),
        ([([7],False)], [[0,6]]),
        ([([9],True)], []),
        ([([6,6],True)], [[0,6]]),
        ([([9,6],True)], [[0,6],[2,8]]),
        ([([1,6,1],False),([3],False),([2],False)], []),
    ]:
        g,x,blocks,cyc = make_host(spec)
        for ns in special:
            assert add_center(g, ns), (spec,ns)
        tests.append((g,x,blocks,cyc))
    for _ in range(84):
        spec = []
        left = rng.randint(2,6)
        while left:
            k = rng.randint(1,min(3,left)); left -= k
            lengths = [rng.randint(2,9) for _ in range(k)]
            cycle = bool(rng.getrandbits(1)) and sum(lengths)>=8 and (k>=2 or lengths==[9])
            spec.append((lengths,cycle))
        g,x,blocks,cyc = make_host(spec)
        if len(x)<5:
            continue
        for _ in range(18):
            rank = rng.randint(2,min(len(x),8))
            ns = rng.sample(sorted(x),rank)
            add_center(g,ns)
        tests.append((g,x,blocks,cyc))
    sums = [0]*6
    for t in tests:
        v = check(*t)
        sums = [a+b for a,b in zip(sums,v)]
    print('seed',SEED,'models',len(tests),'phase assignments',sums[0],
          'double-bad blocks',sums[1],'cross centers with double incidence',sums[2],
          'cross centers',sums[3],'local different-phase centers',sums[4],
          'ordinary bad blocks',sums[5],'PASS')

if __name__ == '__main__':
    main()
