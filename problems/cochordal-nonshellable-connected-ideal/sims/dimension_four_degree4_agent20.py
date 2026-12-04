#!/usr/bin/env python3
"""Exact local diagnostics for the dimension-four degree-four exclusion.
Uses the independent clique-root checker for graph connectivity and F2 CM.
No random assertion is a premise of the analytic proof.
"""
from itertools import combinations
import random
import networkx as nx
from clique_root_shelling_agent20 import (bits, subs, connected, adj_union,
    all_faces, is_cm, edge_connected, masks, adjacency, clique_order)


def shelling(order, prior=()):
    seen = set(prior)
    faces = all_faces(prior)
    assert len(seen) == len(prior)
    for f in order:
        assert f not in seen
        if seen:
            covered = {h for a in bits(f) if f ^ a in faces for h in subs(f ^ a)}
            assert all(h in covered for h in subs(f) if h in faces), f
        seen.add(f)
        faces.update(subs(f))


def grow_edges(edges, seen=0):
    todo = list(edges)
    out = []
    while todo:
        f = next(f for f in todo if not seen or f & seen)
        out.append(f)
        todo.remove(f)
        seen |= f
    return out, seen


def star_extension(earlier, all_facets, face):
    """Append the fixed-face star of a pure two-complex, given the proof's CM hypotheses."""
    bad = [f for f in all_facets if f & face == face]
    assert set(earlier) == set(all_facets) - set(bad)
    if not bad:
        return []
    p = all_faces(earlier) & all_faces(bad)
    edges = [f for f in p if f.bit_count() == 2]
    assert edge_connected(edges) and all_faces(edges) == p
    if face.bit_count() == 1:
        first, seen = grow_edges(edges)
        rest, _ = grow_edges([f ^ face for f in bad if f ^ face not in edges], seen)
        out = [face | f for f in first + rest]
    elif face.bit_count() == 2:
        a, b = list(bits(face))
        endpoints = [u for u in (a, b) if u in p]
        assert endpoints
        first = next(f for f in bad if all((f ^ face) | u in p for u in endpoints))
        out = [first] + [f for f in bad if f != first]
    else:
        assert face.bit_count() == 3 and bad == [face]
        out = bad
    shelling(out, earlier)
    return out


def rooted_order(adj, full, c, facets):
    def key(f):
        s, p, word = full ^ f, c, []
        assert s & c == c and connected(adj, c)
        while p != s:
            choices = adj_union(adj, p) & s & ~p
            assert choices
            a = choices & -choices
            word.append(a)
            p |= a
        return word
    return sorted(facets, key=key)


def rooted_hit_order(adj, A, R, x, z, facets):
    """Keep z outside the growing mandatory connected root; R has size three."""
    full, c = A | R, x
    assert R.bit_count() == 3 and x & z == 0 and connected(adj, A ^ z)
    groups = []
    work = list(facets)
    while c != A ^ z:
        new = adj_union(adj, c) & A & ~z & ~c
        assert new
        a = new & -new
        link = [f for f in work if f & a]
        work = [f for f in work if not f & a]
        assert work
        # All link facets meet the required R in their complementary generator automatically.
        groups.append(rooted_order(adj, full, c, link))
        c |= a
    assert all(f & z and (f & R).bit_count() == 2 for f in work)
    order = work + [f for group in reversed(groups) for f in group]
    shelling(order)
    return order


def base_facets(adj, full, r):
    return [f for f in masks(len(adj), full.bit_count()-r)
            if f & full == f and connected(adj, full ^ f)]


def noncuts(adj, A):
    return [a for a in bits(A) if connected(adj, A ^ a)]


def build_example(rng, r, style):
    # Vertices 0..r-1 form the degree-four vertex's antineighborhood A.
    if style == 0:
        g = nx.path_graph(r)
    elif style == 1:
        g = nx.random_labeled_tree(r, seed=rng.randrange(2**32))
    elif style == 2:
        g = nx.cycle_graph(r)
    else:
        g = nx.random_labeled_tree(r, seed=rng.randrange(2**32))
        for a,b in combinations(range(r), 2):
            if rng.random() < .12 and g.degree(a)<4 and g.degree(b)<4 and not g.has_edge(a,b) and not set(g[a]) & set(g[b]):
                g.add_edge(a,b)
    if max(dict(g.degree()).values()) > 4:
        return None
    Y = list(range(r,r+4))
    w = r+4
    g.add_edges_from((w,y) for y in Y)
    # Prefer attaching degree-two neighbors to all A leaves in half the runs.
    leaves = [u for u in range(r) if g.degree(u)==1]
    rng.shuffle(leaves)
    for y in Y:
        if leaves:
            u = leaves.pop()
            g.add_edge(y,u)
        else:
            u = rng.choice([u for u in range(r) if g.degree(u)<4]) if any(g.degree(u)<4 for u in range(r)) else None
            if u is None:
                return None
            g.add_edge(y,u)
        for _ in range(rng.randrange(3)):
            options = [u for u in range(r) if g.degree(u)<4 and u not in g[y] and not set(g[u]) & set(g[y])]
            if options and rng.random()<.5:
                g.add_edge(y,rng.choice(options))
    if min(dict(g.degree()).values())<2 or max(dict(g.degree()).values())>4 or sum(nx.triangles(g).values()):
        return None
    return g


def degree4_check(g, r):
    n = len(g); full = (1<<n)-1; adj = adjacency(g)
    A = (1<<r)-1; w = 1<<(r+4); Y = full ^ A ^ w
    nc = noncuts(adj,A)
    anchors = {y: adj[y.bit_length()-1] & A for y in bits(Y)
               if (adj[y.bit_length()-1] & A).bit_count()==1}
    safe = [z for z in nc if z not in anchors.values()]
    if safe and anchors:
        v = next(iter(anchors)); x = anchors[v]; z = safe[0]; case=0
    elif safe:
        v = next(bits(Y)); x=z=None; case=1
    else:
        v = next(y for y,a in anchors.items() if a in nc)
        x = anchors[v]
        if len(nc)==2:
            z = next(a for a in nc if a!=x); case=2
        else:
            z=None; case=3
    Q=v|w; H=full^Q; R=Y^v; Rv=adj[v.bit_length()-1]&A
    L=base_facets(adj,H,r)
    L1=[f for f in L if f & Rv != Rv]
    L2=[f for f in L if f & R != R]
    M=[f for f in L1 if f & R != R]
    if not M:
        return case,0,0,0
    cm=is_cm(M)
    if case==3:
        # Construct the retraction onto the boundary of R, not just an H1 count.
        amap = {a:y for y,a in anchors.items() if y!=v}
        rho={y:y for y in bits(R)}
        for a in bits(A^x):
            if a in nc:
                rho[a]=amap[a]
            else:
                seen=x
                while True:
                    nxt=seen | (adj_union(adj,seen)&A&~a)
                    if nxt==seen: break
                    seen=nxt
                rho[a]=amap[next(z for z in nc if z & ~seen and z!=a)]
        assert all((R^y) in all_faces(M) for y in bits(R))
        for f in M:
            image=0
            for a in bits(f): image |= rho[a]
            assert image!=R
        assert not cm
        return case,1,0,0
    if case==1:
        s=H^M[0]
        x=next(bits(s&Rv)); z=next(z for z in safe if z!=x)
    sub=[f for f in M if not f&x]
    assert sub
    order=rooted_hit_order(adj,A,R,x,z,sub)
    if not cm:
        return case,1,0,0
    order += star_extension(order,M,x)
    shelling(order)
    # Only use the full two-root conclusion under its stated intersection/CM hypotheses.
    if not (is_cm(L) and is_cm(L1) and is_cm(L2)):
        return case,1,1,0
    if all_faces(L1)&all_faces(L2)!=all_faces(M):
        return case,1,1,0
    extra1=star_extension(order,L1,R)
    extra2=star_extension(order,L2,Rv)
    order += extra1+extra2
    order += star_extension(order,L,R|Rv) if any(f&(R|Rv)==R|Rv for f in L) else []
    shelling(order)
    F=base_facets(adj,full,r)
    first=[f for f in F if f&Q!=Q]
    shell=clique_order(adj,full,Q,first)+[Q|f for f in order]
    # For r-gap-free graphs the exact intersection identity is automatic.
    if 2*r>n or all((a&b or adj_union(adj,a)&b) for a,b in combinations([full^f for f in F],2)):
        shelling(shell)
        assert set(shell)==set(F)
        return case,1,1,1
    return case,1,1,0


def abstract_tests(rng):
    counts=[0,0,0,0]
    for n in range(4,8):
        tri=masks(n,3)
        families=(list(tri[i] for i in range(len(tri)) if s>>i&1)
                  for s in range(1,1<<len(tri))) if n<=5 else ([f for f in tri if rng.random()<rng.uniform(.2,.8)] for _ in range(400))
        for fs in families:
            if not fs or not is_cm(fs): continue
            for face in all_faces(fs)-{0}:
                old=[f for f in fs if f&face!=face]
                if not old or not is_cm(old): continue
                star_extension(old,fs,face)
                counts[face.bit_count()]+=1
    return counts


def run():
    rng=random.Random(202612041348)
    print('abstract star extensions by fixed-face size:',abstract_tests(rng)[1:],flush=True)
    counts=[[0,0,0,0] for _ in range(4)]
    for r in range(3,10):
        for style in range(4):
            for _ in range(6):
                g=build_example(rng,r,style)
                if g is None: continue
                c,a,b,d=degree4_check(g,r)
                counts[c][0]+=1; counts[c][1]+=a; counts[c][2]+=b; counts[c][3]+=d
    print('degree-four cases [graphs, nonempty M, CM M shellings, full shellings]:',counts)

if __name__=='__main__': run()
