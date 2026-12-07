"""Finite diagnostics for nested block-template sparse-port amplification.
No finite computation is used as a premise of the analytic theorem.
"""
from dataclasses import dataclass
from collections import defaultdict
import random
import networkx as nx


@dataclass
class Cert:
    core: set
    region: set
    cells: list
    children: list


@dataclass
class State:
    graph: nx.Graph
    label: dict
    code: dict                 # suffix only: label is implicit prefix
    H: int
    cert: Cert


def trie_prefix(codes):
    p = codes[0]
    for c in codes[1:]:
        while not c.startswith(p):
            p = p[:-1]
    return p


def validate_support(G, cells):
    cellof = {v: i for i, C in enumerate(cells) for v in C}
    assert len(cellof) == len(G) == sum(map(len, cells))
    seen = {}
    for v in G:
        i = cellof[v]
        sig = {cellof[w] for w in G[v] if cellof[w] != i}
        if i in seen:
            assert seen[i] == sig, (i, v, seen[i], sig)
        else:
            seen[i] = sig
    return cellof


def all_certs(c):
    yield c
    for ch in c.children:
        yield from all_certs(ch)


def validate(s, B, cap, prefix=True, full_support=True):
    G, label, code = s.graph, s.label, s.code
    assert set(G) == set(label) == set(code)
    assert nx.is_connected(G)
    assert len({(label[v], code[v]) for v in G}) == len(G)
    assert all(len(code[v]) == s.H for v in G)
    assert all(G.degree(v) <= cap[label[v]] for v in G)
    assert all(label[u] == label[v] or B.has_edge(label[u], label[v]) for u, v in G.edges)
    if full_support:
        for v in G:
            assert set(B[label[v]]) <= {label[w] for w in G[v]}
    label_vertices = defaultdict(set)
    for v in G:
        label_vertices[label[v]].add(v)
    count = 0
    for c in all_certs(s.cert):
        count += 1
        assert c.core <= c.region <= set(G)
        assert nx.is_connected(G.subgraph(c.core))
        cellof = validate_support(G, c.cells)
        for C in c.cells:
            assert C
            v = next(iter(C))
            l = label[v]
            assert all(label[w] == l for w in C)
            if not C <= c.region:
                assert len(C) == 1 and not (C & c.region)
            if prefix:
                p = trie_prefix([code[w] for w in C])
                assert {w for w in label_vertices[l] if code[w].startswith(p)} == C
        for l in B:
            C = {v for v in c.core if label[v] == l}
            assert C and c.cells[cellof[next(iter(C))]] == C
        assert len(c.children) in (0, 2)
        if c.children:
            x, y = c.children
            assert not x.region & y.region
            for child in c.children:
                assert child.core <= c.core and child.region <= c.region
                for C in child.cells:
                    assert len({cellof[v] for v in C}) == 1
    return count


def base(B):
    G = B.copy()
    return State(G, {v: v for v in G}, {v: '' for v in G}, 0,
                 Cert(set(G), set(G), [{v} for v in G], []))


def amp(s, B, p, e, t, parent_walk, terminal_walk, bridge_walk):
    H = s.H
    G = nx.Graph()
    label = {}
    local = {}                 # vertex -> (category, local code)
    maps = []
    blocks = []
    pc = []                   # parent connector interiors by child prefix
    tc = []                   # terminal connector interiors by leaf prefix

    def new(l, cat, loc):
        v = len(label)
        G.add_node(v)
        label[v] = l
        local[v] = (cat, loc)
        return v

    def add_walk(u, v, walk, category, loc):
        assert label[u] == walk[0] and label[v] == walk[-1]
        inn = [new(l, (*category, i), loc) for i, l in enumerate(walk[1:-1], 1)]
        nx.add_path(G, [u, *inn, v])
        return inn

    for side in (0, 1):
        mp = {v: new(s.label[v], ('old', side), s.code[v]) for v in s.graph}
        maps.append(mp)
        G.add_edges_from((mp[u], mp[v]) for u, v in s.graph.edges)
        leaves = {s.code[v]: v for v in s.graph if s.label[v] == t}
        assert leaves
        prefixes = sorted({c[:i] for c in leaves for i in range(H + 1)}, key=lambda x: (len(x), x))
        b = {}
        for c in prefixes:
            b[c] = {l: new(l, ('block', side, len(c)), c) for l in B}
            G.add_edges_from((b[c][l], b[c][m]) for l, m in B.edges)
        blocks.append(b)
        P, T = {}, {}
        for c in prefixes:
            if c:
                P[c] = add_walk(b[c[:-1]][p], b[c][e], parent_walk,
                                ('parent', side, len(c)), c)
            if c in leaves:
                T[c] = add_walk(b[c][t], mp[leaves[c]], terminal_walk,
                                ('terminal', side), c)
        pc.append(P)
        tc.append(T)
    bridge = add_walk(blocks[0][''][e], blocks[1][''][e], bridge_walk,
                      ('bridge',), '')

    # Per-label dyadic packing. Category local addresses have common length.
    cats = defaultdict(dict)
    for v, (cat, loc) in local.items():
        old = cats[label[v]].setdefault(cat, len(loc))
        assert old == len(loc)
    needed = max(sum(1 << d for d in cc.values()) for cc in cats.values())
    Hnew = (needed - 1).bit_length()
    code = {}
    for l, cc in cats.items():
        offset = 0
        prefix = {}
        for cat, d in sorted(cc.items(), key=lambda cd: (-cd[1], cd[0])):
            assert offset % (1 << d) == 0
            prefix[cat] = format(offset >> d, f'0{Hnew-d}b') if Hnew > d else ''
            offset += 1 << d
        for v in (w for w in G if label[w] == l):
            cat, loc = local[v]
            code[v] = prefix[cat] + loc

    def extend(c, side):
        mp, b, P, T = maps[side], blocks[side], pc[side], tc[side]
        cells = [{mp[v] for v in C} for C in c.cells]
        covered = set().union(*cells)
        region = {mp[v] for v in c.region}
        for C in c.cells:
            if s.label[next(iter(C))] != t:
                continue
            pref = trie_prefix([s.code[v] for v in C])
            groups = defaultdict(set)
            for k, block in b.items():
                if k.startswith(pref):
                    for l, v in block.items():
                        groups['block', len(k), l].add(v)
            for k, inn in P.items():
                if len(k) > len(pref) and k.startswith(pref):
                    for i, v in enumerate(inn):
                        groups['parent', len(k), i].add(v)
            for k, inn in T.items():
                if k.startswith(pref):
                    for i, v in enumerate(inn):
                        groups['terminal', i].add(v)
            for W in groups.values():
                assert not W & covered
                covered |= W
                cells.append(W)
                if C <= c.region:
                    region |= W
        cells.extend({v} for v in G if v not in covered)
        return Cert({mp[v] for v in c.core}, region, cells,
                    [extend(child, side) for child in c.children])

    children = [extend(s.cert, side) for side in (0, 1)]
    top = defaultdict(set)
    for v in G:
        top[label[v]].add(v)
    return State(G, label, code, Hnew, Cert(set(G), set(G), list(top.values()), children))


def restrict_cert(c, V):
    assert c.core <= V
    return Cert(c.core, c.region & V, [C & V for C in c.cells if C & V],
                [restrict_cert(ch, V) for ch in c.children])


def check_actual_children(s, B, cap, rng, samples):
    if not s.cert.children:
        return 0
    G = s.graph
    count = 0
    W = nx.diameter(B) + 1
    roots = list(G)
    rng.shuffle(roots)
    for x in roots[:samples]:
        c = next(ch for ch in s.cert.children if x not in ch.region)
        D = nx.single_source_shortest_path_length(G, x)
        vals = [D[v] for v in c.core]
        assert min(vals) >= 1 and max(vals) - min(vals) < W
        # All cells of the chosen partition have constant root distance.
        assert all(len({D[v] for v in C}) == 1 for C in c.cells)
        Vw = {v for v in G if min(vals) <= D[v] < min(vals) + W}
        for V in (set(G) - {x}, Vw):
            comp = nx.node_connected_component(G.subgraph(V), next(iter(c.core)))
            assert c.core <= comp and x not in comp
            sub = State(G.subgraph(comp).copy(), {v:s.label[v] for v in comp},
                        {v:s.code[v] for v in comp}, s.H, restrict_cert(c, comp))
            validate(sub, B, cap, full_support=False)
            count += 1
    return count


def instance(bip=False, L=1):
    # Saturated cycle vertices, two distinct sparse ports, spare p/e template.
    # Nonbipartite triangle plus extra edges is allowed, but use an odd cycle
    # of length 9 so selected ports are far from e.
    B = nx.cycle_graph(10 if bip else 9)
    nextv = len(B)
    if bip:
        # Attach active vertices t at distance 2 from active cycle vertex.
        for z in (2, 6, 8):
            nx.add_path(B, [z, nextv, nextv+1, nextv+2])
            nextv += 3
        ts = [11,14,17]
        epath = [0, nextv, nextv+1, nextv+2, nextv+3]
        nx.add_path(B, epath)
        e, p = epath[2], epath[4]
        parent = [p, epath[3], e]
        bridge = [e, epath[3], p, epath[3], e]
        terms = {t:[t,t+1,t] for t in ts}
        cap = {v: (3 if c == 0 else 2) for v,c in nx.bipartite.color(B).items()}
        # nx chooses root color 1, invert to put old even cycle vertices active.
        if cap[0] != 3:
            cap = {v:5-c for v,c in cap.items()}
    else:
        for z in (2, 5, 7):
            nx.add_path(B, [z, nextv, nextv+1])
            nextv += 2
        ts = [9,11,13]
        e,p = nextv,nextv+1
        nx.add_path(B, [0,e,p])
        parent, bridge = [p,e], [e,e]
        terms = {t:[t,t] for t in ts}
        cap = dict.fromkeys(B,3)
    layer = None
    if L > 1:
        assert not bip and L % 2 == 0
        # Replacing every B edge by an even path. Connector walks now use
        # the same labels, preserving full adjacency support.
        old = B.copy()
        B = nx.Graph(); B.add_nodes_from(old)
        path = {}
        layer = dict.fromkeys(old, 0)
        nv = max(old)+1
        for a,b in old.edges:
            q = [a,*range(nv,nv+L-1),b]; nv+=L-1
            nx.add_path(B,q); path[a,b]=q; path[b,a]=q[::-1]
            for i,v in enumerate(q):
                layer[v] = min(i,L-i)
        parent = path[p,e]
        bridge = path[e,p]+path[p,e][1:]
        terms = {t:path[t,t+1]+path[t+1,t][1:] for t in ts}
        cap = {v:3 if v in old else 2 for v in B}
    assert all(B.degree(v) <= cap[v] for v in B)
    assert cap[p]-B.degree(p) >= 2 and cap[e]-B.degree(e) >= 1
    assert all(cap[t]-B.degree(t)>=1 and nx.shortest_path_length(B,e,t)>=3 for t in ts)
    return B, cap, p,e,ts,parent,terms,bridge,layer


def main():
    rng=random.Random(99)
    checks=children=0
    for bip,L,rounds in [(False,1,3),(True,1,2),(False,4,2)]:
        B, cap,p,e,ts,parent,terms,bridge,layer=instance(bip,L)
        s=base(B); checks+=validate(s,B,cap)
        for j,t in enumerate(ts[:rounds]):
            s=amp(s,B,p,e,t,parent,terms[t],bridge)
            checks+=validate(s,B,cap)
            assert nx.girth(s.graph) >= 5
            if bip or L%2==0:
                assert nx.is_bipartite(s.graph)
            if layer is not None:
                m = L//2
                assert all(abs(layer[s.label[u]]-layer[s.label[v]])<=1 for u,v in s.graph.edges)
                for i in range(-m+1,m+1):
                    V = [v for v in s.graph if i <= layer[s.label[v]] < i+m]
                    assert not V or nx.is_forest(s.graph.subgraph(V))
            children+=check_actual_children(s,B,cap,rng,6 if j<2 else 2)
            print('case',bip,L,'round',j+1,'vertices',len(s.graph),'suffix',s.H,'certificate',sum(1 for _ in all_certs(s.cert)),flush=True)
    print('PASS certificate partitions:',checks,'actual recursive move restrictions:',children)


if __name__=='__main__':
    main()
