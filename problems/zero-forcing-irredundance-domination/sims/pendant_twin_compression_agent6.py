"""Independent exact bitmask closure tests for weighted pendant-twin compression.
Python 3 + NetworkX. Tests all atlas graphs, and seeded expanded cores.
The theorem is analytic; these are finite regression checks, not its proof.
"""
import networkx as nx
import random


def closure_table(g):
    n = len(g)
    adj = [sum(1 << v for v in g[u]) for u in range(n)]
    allv = (1 << n) - 1
    cl = [0] * (1 << n)
    for s in range(allv, -1, -1):
        a = s
        while a:
            bit = a & -a
            a -= bit
            w = adj[bit.bit_length()-1] & (allv ^ s)
            if w and not w & (w-1):
                cl[s] = cl[s | w]
                break
        else:
            cl[s] = s
    return adj, cl


def is_zir(s, cl):
    a = s
    while a:
        bit = a & -a
        a -= bit
        if cl[s ^ bit] & bit:
            return False
    return True


def dominates(s, adj):
    return all((s >> u) & 1 or a & s for u, a in enumerate(adj))


def compress(g):
    # Adjacent degree-one vertices form K2 components, left untouched.
    groups = {v: sorted(w for w in g[v] if g.degree(w) == 1)
              for v in g if g.degree(v) >= 2}
    groups = {v: L for v, L in groups.items() if len(L) >= 2}
    omitted = {w for L in groups.values() for w in L[2:]}
    keep = sorted(set(g)-omitted)
    old_to_new = {v: i for i,v in enumerate(keep)}
    h = nx.relabel_nodes(g.subgraph(keep), old_to_new, copy=True)
    weights = [1] * len(h)
    for L in groups.values():
        weights[old_to_new[L[0]]] = len(L)-1
    return h, weights, groups, old_to_new


def mask_to_compressed(s, groups, mp):
    omitted = {w for L in groups.values() for w in L}
    t = sum(1 << j for i,j in mp.items() if i not in omitted and (s >> i) & 1)
    for L in groups.values():
        k = sum((s >> w) & 1 for w in L)
        if k:
            t |= 1 << mp[L[0]]
        if k == len(L):
            t |= 1 << mp[L[1]]
    return t


def compressed_to_mask(t, groups, mp):
    omitted = {w for L in groups.values() for w in L}
    s = sum(1 << i for i,j in mp.items() if i not in omitted and (t >> j) & 1)
    for L in groups.values():
        if (t >> mp[L[0]]) & 1:
            s |= sum(1 << w for w in L[:-1])
        if (t >> mp[L[1]]) & 1:
            s |= 1 << L[-1]
    return s


def weight(t, weights):
    return sum(w for j,w in enumerate(weights) if (t >> j) & 1)


def check(g, all_maps):
    g = nx.convert_node_labels_to_integers(g)
    h, weights, groups, mp = compress(g)
    adj, cl = closure_table(g)
    ah, ch = closure_table(h)
    z = zd = wz = wzd = -1
    c = d = 0
    for s in range(1 << len(g)):
        if not is_zir(s, cl):
            continue
        z = max(z, s.bit_count())
        dom = dominates(s, adj)
        if dom:
            zd = max(zd, s.bit_count())
        if all_maps:
            t = mask_to_compressed(s, groups, mp)
            assert is_zir(t, ch) and weight(t, weights) >= s.bit_count()
            assert dominates(t, ah) == dom
            c += 1
    for t in range(1 << len(h)):
        if not is_zir(t, ch):
            continue
        wt = weight(t, weights)
        wz = max(wz, wt)
        dom = dominates(t, ah)
        if dom:
            wzd = max(wzd, wt)
        if all_maps:
            # A light-only choice maps to exactly one actual leaf, not r-1.
            s = compressed_to_mask(t, groups, mp)
            assert is_zir(s, cl) and s.bit_count() == wt
            assert dominates(s, adj) == dom
            d += 1
    assert (z,zd)==(wz,wzd), (list(g.edges),z,zd,wz,wzd)
    return c,d


def main():
    total = [0,0]
    atlas = nx.graph_atlas_g()
    for g in atlas:
        for i,k in enumerate(check(g, True)):
            total[i]+=k
    print('atlas graphs=%d; forward ZIr maps=%d; reverse ZIr maps=%d' % (len(atlas),*total),flush=True)
    rng = random.Random(60071)
    count=0
    for _ in range(400):
        n = rng.randrange(1,8)
        g = nx.gnp_random_graph(n,rng.choice([.2,.4,.7]),seed=rng)
        for v in range(n):
            for k in range(min(rng.randrange(0,6),16-len(g))):
                g.add_edge(v,len(g))
        check(g,True)
        count+=1
    print('seeded expanded cores=%d; all exact maxima and maps PASS' % count)


if __name__ == '__main__':
    main()
