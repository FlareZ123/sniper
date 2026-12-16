#!/usr/bin/env python3
"""Deterministic diagnostics for the multi-terminal deletion and bad-forest lemmas.
No finite computation is used as a premise of the analytic theorem.
"""
from itertools import combinations, product
from random import Random
from collections import Counter, defaultdict


def components(vertices, edges):
    rem = set(vertices)
    adj = defaultdict(set)
    for a, b in edges:
        adj[a].add(b)
        adj[b].add(a)
    out = []
    while rem:
        seed = min(rem)
        comp = {seed}
        todo = [seed]
        rem.remove(seed)
        while todo:
            u = todo.pop()
            nxt = adj[u] & rem
            rem.difference_update(nxt)
            comp.update(nxt)
            todo.extend(nxt)
        out.append(comp)
    return out


def core_diagnostic():
    counts = Counter()
    for n in range(3, 11):
        shapes = [('path', [(i, i + 1) for i in range(n - 1)])]
        if n >= 4:
            for lengths in product(range(1, n), repeat=3):
                if sum(lengths) != n - 1 or tuple(sorted(lengths)) != lengths:
                    continue
                edges, nxt = [], 1
                for length in lengths:
                    prev = 0
                    for _ in range(length):
                        edges.append((prev, nxt))
                        prev, nxt = nxt, nxt + 1
                shapes.append(('claw', edges))
        for lengths in product(range(n), repeat=3):
            if sum(lengths) != n - 3 or tuple(sorted(lengths)) != lengths:
                continue
            edges, nxt = [(0, 1), (0, 2), (1, 2)], 3
            for j, length in enumerate(lengths):
                prev = j
                for _ in range(length):
                    edges.append((prev, nxt))
                    prev, nxt = nxt, nxt + 1
            shapes.append(('triangle', edges))
        for typ, edges in shapes:
            def cc(rem):
                live = set(range(n)) - set(rem)
                return components(live, [(a, b) for a, b in edges if a in live and b in live])
            nc = [p for p in range(n) if len(cc([p])) == 1]
            assert len(nc) == (2 if typ == 'path' else 3)
            assert sum(len(cc([p])) == 3 for p in range(n)) <= 1
            assert all(len(cc([p])) <= 3 for p in range(n))
            pairs = [(set(e), len(cc(e))) for e in combinations(range(n), 2)]
            singleton_pairs = []
            for p in range(n):
                for comp in cc([p]):
                    if len(comp) == 1:
                        q = next(iter(comp))
                        singleton_pairs.append(({p, q}, len(cc([p, q]))))
            if typ == 'path':
                patterns = [({nc[0]}, {nc[1]}, {j for j in range(n) if mask >> j & 1}) for mask in range(1, 1 << n)]
            else:
                patterns = [tuple({j} for j in nc)]
            for pat in patterns:
                counts['core patterns'] += 1
                for e, m in pairs:
                    t = sum(r <= e for r in pat)
                    assert m + t <= 4, (typ, edges, pat, e, m, t)
                    counts['two-mark bounds'] += 1
                for e, m in singleton_pairs:
                    t = sum(r <= e for r in pat)
                    assert m + t <= 3, (typ, edges, pat, e, m, t)
                    counts['near-leaf bounds'] += 1
    return counts


def random_terminal_graph(rng, m, c):
    adj = [0] * m
    branches = []
    def add(a, b):
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    for _ in range(c):
        start = len(adj)
        k = rng.randint(1, 4)
        adj.extend([0] * k)
        branch = list(range(start, start + k))
        branches.append(branch)
        for i in branch[1:]:
            add(i, rng.randrange(start, i))
        for a, b in combinations(branch, 2):
            if rng.random() < 0.2:
                add(a, b)
        for a in branch:
            for b in range(m):
                if rng.random() < 0.35:
                    add(a, b)
        if not any(adj[a] & ((1 << m) - 1) for a in branch):
            add(rng.choice(branch), rng.randrange(m))
    return adj, branches


def connected_mask(adj, mask):
    if not mask:
        return False
    seen = mask & -mask
    todo = seen
    while todo:
        bit = todo & -todo
        todo ^= bit
        new = adj[bit.bit_length() - 1] & mask & ~seen
        todo |= new
        seen |= new
    return seen == mask


def terminal_diagnostic():
    rng = Random(3620261205)
    counts = Counter()
    for _ in range(16000):
        m = rng.randint(1, 4)
        t = rng.randint(0, 3)
        bound = 2 ** (m - 1) + t + 1
        c = rng.choice([max(1, bound - 2), max(1, bound - 1), bound, bound + 1])
        adj, branches = random_terminal_graph(rng, m, c)
        full = (1 << len(adj)) - 1
        if not connected_mask(adj, full):
            continue
        H = list(range(m, len(adj)))
        roots = [set(rng.sample(H, rng.randint(1, min(4, len(H))))) for _ in range(t)]
        def permitted(deletions):
            mask = full ^ sum(1 << x for x in deletions)
            return connected_mask(adj, mask) and all(not r <= deletions for r in roots)
        U = [u for u in H if permitted({u})]
        assert len(U) >= c - m + 1 - t, (m, c, t, U)
        counts['leaf supply tests'] += 1
        if c >= bound:
            es = [(u, v) for u, v in combinations(U, 2) if permitted({u, v})]
            assert len(U) >= 2 and len(components(U, es)) == 1, (m, c, t, roots, U, es)
            counts[f'pair graph m={m}'] += 1
    return counts


def rank2(vectors):
    piv = {}
    for x in vectors:
        while x:
            k = x.bit_length() - 1
            if k in piv:
                x ^= piv[k]
            else:
                piv[k] = x
                break
    return len(piv)


def shell_test(tris, H, P):
    """Use explicit shelling construction and literal triangle intersection checks."""
    H, P = set(H), set(P)
    horiz = defaultdict(list)
    vertical = defaultdict(list)
    marked = []
    outside = []
    for tri in sorted(tris):
        marks = sorted(set(tri) & P)
        if not marks:
            outside.append(tri)
        elif len(marks) == 1:
            p = marks[0]
            u, v = sorted(set(tri) & H)
            horiz[p].append((u, v, tri))
        elif len(marks) == 2:
            u = next(iter(set(tri) & H))
            vertical[tuple(marks)].append((u, tri))
        else:
            marked.append(tri)
    edges = sorted(vertical)
    assert all(tuple(e) in vertical for tri in marked for e in combinations(tri, 2))
    states = defaultdict(set)
    for p, es in horiz.items():
        for u, v, tri in es:
            states[p].update((u, v))
    for (p, q), ts in vertical.items():
        for u, tri in ts:
            states[p].add(u)
            states[q].add(u)
    labels = set(states)
    if not labels or len(components(labels, edges)) != 1:
        return None
    ready = {p for p in labels if horiz[p] and len(components(states[p], [(u,v) for u,v,_ in horiz[p]])) == 1}
    bad = labels - ready
    bad_edges = [(p,q) for p,q in edges if p in bad and q in bad]
    bad_comps = components(bad, bad_edges)
    if len(bad_edges) != len(bad) - len(bad_comps):
        return None
    # Build Gamma and compute the projected binary cycle space independently.
    Gverts = [(p,u) for p in labels for u in states[p]]
    adj = defaultdict(list)
    color = {e:i for i,e in enumerate(edges)}
    def edge(a,b,v):
        adj[a].append((b,v))
        adj[b].append((a,v))
    for p,es in horiz.items():
        for u,v,_ in es:
            edge((p,u),(p,v),0)
    for (p,q),ts in vertical.items():
        for u,_ in ts:
            edge((p,u),(q,u),1<<color[p,q])
    root = min(Gverts)
    dist = {root:0}
    todo = [root]
    cycles = []
    while todo:
        a = todo.pop()
        for b,v in adj[a]:
            if b not in dist:
                dist[b] = dist[a]^v
                todo.append(b)
            else:
                cycles.append(dist[a]^dist[b]^v)
    if len(dist) != len(Gverts) or not any(horiz.values()):
        return None
    projected = rank2(cycles)
    tri_vectors = [sum(1<<color[e] for e in combinations(tri,2)) for tri in marked]
    target = len(edges)-len(labels)+1
    if rank2(cycles+tri_vectors) != target:
        return None
    # Start with all outside facets (the complete triangle block); its own
    # shellability is known. Every new facet is checked against the full prefix.
    old_faces = {frozenset(s) for tri in outside for k in (1,2,3) for s in combinations(tri,k)}
    appended = set(outside)
    def add(tri):
        if tri in appended:
            return
        singles = {x for x in tri if frozenset([x]) in old_faces}
        ridges = [set(e) for e in combinations(tri,2) if frozenset(e) in old_faces]
        assert ridges and singles <= set.union(*ridges), ('bad attachment',tri,singles,ridges)
        appended.add(tri)
        old_faces.update(frozenset(s) for k in (1,2,3) for s in combinations(tri,k))
    def active(p,u):
        return frozenset([p,u]) in old_faces
    def oldmark(p):
        return frozenset([p]) in old_faces
    def oldedge(p,q):
        return frozenset([p,q]) in old_faces
    def hor_shell(p):
        es = horiz[p]
        if not oldmark(p):
            add(es[0][2])
        while any(tri not in appended for _,_,tri in es):
            found = False
            for u,v,tri in es:
                if tri not in appended and (active(p,u) or active(p,v)):
                    add(tri)
                    found = True
            assert found
    for p in sorted(ready):
        hor_shell(p)
    for p,q in edges:
        if p in ready and q in ready:
            for u,tri in vertical[p,q]:
                add(tri)
    # Group bad states by horizontal and ready-color relations.
    group_of, members, group_colors = {}, {}, defaultdict(set)
    groups_of_label = defaultdict(list)
    group_id = 0
    for p in sorted(bad):
        links = [(u,v) for u,v,_ in horiz[p]]
        for e,ts in vertical.items():
            if p in e and next(x for x in e if x!=p) in ready:
                coords = [u for u,_ in ts]
                links += [(coords[0],u) for u in coords[1:]]
        for comp in components(states[p],links):
            i = group_id
            group_id += 1
            members[i] = (p,comp)
            groups_of_label[p].append(i)
            for u in comp:
                group_of[p,u] = i
    for e,ts in vertical.items():
        if sum(p in bad for p in e)==1:
            p = next(p for p in e if p in bad)
            g = group_of[p,ts[0][0]]
            assert all(group_of[p,u]==g for u,_ in ts)
            group_colors[g].add(e)
    bad_links = []
    for p,q in bad_edges:
        for u,tri in vertical[p,q]:
            bad_links.append((group_of[p,u],group_of[q,u],u,tri))
    UG = components(members,[(a,b) for a,b,_,_ in bad_links])
    comp_of = {g:i for i,C in enumerate(UG) for g in C}
    W = []
    for tri in marked:
        cross = [e for e in combinations(tri,2) if sum(p in bad for p in e)==1]
        if cross:
            assert len(cross)==2
            gs = []
            for e in cross:
                p = next(p for p in e if p in bad)
                gs.append(group_of[p,vertical[e][0][0]])
            W.append((comp_of[gs[0]],comp_of[gs[1]],cross[0],cross[1],tri))
    done_groups, done_U = set(), set()
    def saturate_group(g):
        p, coords = members[g]
        assert any(active(p,u) for u in coords)
        while not all(active(p,u) for u in coords):
            before = sum(active(p,u) for u in coords)
            for u,v,tri in horiz[p]:
                if u in coords and v in coords and (active(p,u) or active(p,v)):
                    add(tri)
            for e in group_colors[g]:
                if not oldedge(*e):
                    for u,tri in vertical[e]:
                        if active(p,u):
                            add(tri)
                            break
                if oldedge(*e):
                    for u,tri in vertical[e]:
                        add(tri)
            assert sum(active(p,u) for u in coords)>before
        for u,v,tri in horiz[p]:
            if u in coords and v in coords:
                add(tri)
        for e in group_colors[g]:
            for u,tri in vertical[e]:
                add(tri)
        done_groups.add(g)
    def saturate_U(U, start):
        saturate_group(start)
        while not UG[U] <= done_groups:
            hit = False
            for a,b,u,tri in bad_links:
                if a in done_groups and b in UG[U]-done_groups:
                    add(tri);saturate_group(b);hit=True
                elif b in done_groups and a in UG[U]-done_groups:
                    add(tri);saturate_group(a);hit=True
            assert hit
        done_U.add(U)
    for B in bad_comps:
        groups = {g for p in B for g in groups_of_label[p]}
        Us = {comp_of[g] for g in groups}
        start = next((g for g in groups if group_colors[g]),None)
        if start is not None:
            e = min(group_colors[start])
            u,tri = vertical[e][0]
            add(tri)
        else:
            p = next(p for p in B if horiz[p])
            u,v,tri = horiz[p][0]
            add(tri)
            start = group_of[p,u]
        saturate_U(comp_of[start],start)
        while not Us <= done_U:
            hit = False
            for a,b,e1,e2,tri in W:
                if b in done_U and a in Us-done_U:
                    a,b,e1,e2 = b,a,e2,e1
                if a in done_U and b in Us-done_U:
                    assert oldedge(*e1)
                    add(tri)
                    p = next(p for p in e2 if p in bad)
                    u,tri2 = vertical[e2][0]
                    add(tri2)
                    saturate_U(b,group_of[p,u])
                    hit=True
            assert hit
    for tri in sorted(tris):
        add(tri)
    assert appended == set(tris)
    return (len(bad), target-projected, sum(len(UG[i])>1 for i in range(len(UG))))


def relative_diagnostic():
    rng = Random(36673652)
    counts = Counter()
    # A marked triangle is necessary to connect two groups of the bad mark 5.
    H = range(4)
    P = range(4,7)
    tris = set(combinations(H,3))
    for p in (4,6):
        for u,v in [(0,1),(1,2),(2,3)]:
            tris.add(tuple(sorted((u,v,p))))
    for u,p,q in [(0,4,5),(3,5,6),(1,4,6)]:
        tris.add((u,p,q))
    tris.add((4,5,6))
    ans = shell_test(tris,H,P)
    assert ans is not None and ans[0]==1 and ans[1]==1, ans
    counts['explicit marked-only bridge'] += 1
    for _ in range(5000):
        h = rng.randint(3,6)
        m = rng.randint(3,8)
        H = list(range(h));P=list(range(h,h+m))
        want_bad = set(rng.sample(P,rng.randint(0,m)))
        tris = set(combinations(H,3))
        for p in P:
            if p not in want_bad:
                for j in range(1,h):
                    tris.add((rng.randrange(j),j,p))
                for u,v in combinations(H,2):
                    if rng.random()<0.2:
                        tris.add((u,v,p))
            else:
                for u,v in combinations(H,2):
                    if rng.random()<0.12:
                        tris.add((u,v,p))
        T = set()
        bad_T = []
        for p,q in combinations(P,2):
            if rng.random()>0.55:
                continue
            if p in want_bad and q in want_bad:
                if any({p,q}<=C for C in components(want_bad,bad_T)):
                    continue
                bad_T.append((p,q))
            T.add((p,q))
            for u in rng.sample(H,rng.randint(1,h)):
                tris.add((u,p,q))
        for tri in combinations(P,3):
            if all(e in T for e in combinations(tri,2)) and rng.random()<0.5:
                tris.add(tri)
        ans = shell_test(tris,H,P)
        if ans is not None:
            b,deficit,multi = ans
            counts['constructed shellings'] += 1
            counts['nonzero bad marks'] += b>0
            counts['marked-only needed for cycle span'] += deficit>0
            counts['multiple-group U present'] += multi>0
            counts['max bad marks'] = max(counts['max bad marks'],b)
    return counts


if __name__ == '__main__':
    for part in (core_diagnostic,terminal_diagnostic,relative_diagnostic):
        print(part.__name__,dict(part()))
    print('PASS')
