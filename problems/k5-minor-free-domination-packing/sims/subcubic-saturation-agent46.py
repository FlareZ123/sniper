"""Finite diagnostics for the analytic subcubic saturation theorem.
Python 3 + NetworkX; no optimizer or external data beyond graph_atlas_g().
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx


def matching_parameters(g):
    n = len(g)
    adj = [sum(1 << j for j in g[i]) for i in range(n)]
    full = (1 << n) - 1
    def bits(mask):
        while mask:
            x = mask & -mask
            yield x.bit_length() - 1
            mask ^= x
    @lru_cache(None)
    def induced(mask):
        if not mask:
            return 0
        v = (mask & -mask).bit_length() - 1
        rest = mask ^ (1 << v)
        return max([induced(rest)] + [
            1 + induced(rest & ~(adj[v] | adj[w] | (1 << w)))
            for w in bits(rest & adj[v])])
    @lru_cache(None)
    def saturation(mask, exposed):
        if not mask:
            return 0
        v = (mask & -mask).bit_length() - 1
        rest = mask ^ (1 << v)
        return min(([saturation(rest, exposed | (1 << v))]
                    if not adj[v] & exposed else [n + 1]) + [
            1 + saturation(rest ^ (1 << w), exposed)
            for w in bits(rest & adj[v])])
    return induced(full), saturation(full, 0)


def subdivision_parameters(g):
    # Independent exact set-cover and conflict-graph computations.
    n = len(g)
    h = nx.Graph()
    h.add_nodes_from(range(n))
    for i, (v, w) in enumerate(g.edges(), n):
        h.add_edges_from(((v, i), (w, i)))
    N = len(h)
    if N == 0:
        return 0, 0
    closed = [(1 << v) | sum(1 << w for w in h[v]) for v in range(N)]
    two = [sum(1 << w for w in nx.single_source_shortest_path_length(h, v, cutoff=2))
           for v in range(N)]
    def bits(mask):
        while mask:
            x = mask & -mask
            yield x.bit_length() - 1
            mask ^= x
    @lru_cache(None)
    def domination(mask):
        if not mask:
            return 0
        v = min(bits(mask), key=lambda w: closed[w].bit_count())
        return 1 + min(domination(mask & ~closed[w]) for w in bits(closed[v]))
    @lru_cache(None)
    def packing(mask):
        if not mask:
            return 0
        v = max(bits(mask), key=lambda w: (two[w] & mask).bit_count())
        return max(packing(mask ^ (1 << v)), 1 + packing(mask & ~two[v]))
    return domination((1 << N) - 1), packing((1 << N) - 1)


def reductions(g):
    # Return every local rule instance (not just one), with explicit witnesses.
    for v in g:
        if g.degree(v) == 1:
            a = next(iter(g[v]))
            for b in sorted(set(g[a]) - {v}):
                yield 'leaf', {v,a,b}, [(a,b)], []
        if g.degree(v) == 2:
            a,b = list(g[v])
            if g.has_edge(a,b):
                yield 'triangle', {v,a,b}, [(a,b)], []
            for w in g[v]:
                if g.degree(w) == 2:
                    x = next(iter(set(g[v])-{w}))
                    y = next(iter(set(g[w])-{v}))
                    if x != y:
                        yield 'adjacent degree2', {v,w,x,y}, [(v,x),(w,y)], [(v,w)]
        if g.degree(v) != 3:
            continue
        for a,b in combinations([w for w in g[v] if g.degree(w)==2],2):
            w = next(iter(set(g[v])-{a,b}))
            x = next(iter(set(g[a])-{v}))
            y = next(iter(set(g[b])-{v}))
            # This rule is invoked only after simpler triangle/degree2 rules.
            if x in {a,b,w} or y in {a,b,w} or g.degree(x)!=3 or g.degree(y)!=3:
                continue
            if x==y:
                yield 'two degree2, common end', {v,a,b,w,x}, [(v,w),(x,a)], [(v,a)]
            elif g.has_edge(x,y):
                yield 'two degree2, adjacent ends', {v,a,b,w,x,y}, [(v,w),(x,y)], [(v,a)]
            else:
                X,Y = set(g[x])-{a},set(g[y])-{b}
                Z = X|Y
                if Z & {v,a,b,x,y}:
                    continue
                zx,zy = next((p,q) for p in sorted(X) for q in sorted(Y) if p!=q)
                R = {v,a,b,x,y}|Z
                L = [(x,zx),(y,zy),(v,a)]
                occupied = {z for e in L for z in e}
                for z in sorted(Z-occupied):
                    if z not in occupied:
                        choices = sorted(set(g[z])-occupied)
                        if choices:
                            t = choices[0]
                            L.append((z,t))
                            occupied.update((z,t))
                yield 'two degree2, distinct ends', R|occupied, L, [(a,x),(b,y)]


def check_reduction(g, rule, R, L, K):
    def ends(E):
        return [v for e in E for v in e]
    for E in (L,K):
        vs=ends(E)
        assert len(set(vs))==len(vs) and set(vs)<=R and all(g.has_edge(*e) for e in E)
    k=set(ends(K))
    assert g.subgraph(k).number_of_edges()==len(K)
    assert all(set(g[v])<=R for v in k)
    unmatched=R-set(ends(L))
    assert all(set(g[v])<=set(ends(L)) for v in unmatched), (rule, g.edges(),R,L,K)
    assert len(R)+2*len(K)>=3*len(L)


def is_k33(g):
    return len(g)==6 and g.number_of_edges()==9 and nx.is_isomorphic(g,nx.complete_bipartite_graph(3,3))


def subcubic_check(g,m,s):
    bad = sum(is_k33(g.subgraph(C)) for C in nx.connected_components(g))
    n=len(g)
    assert 3*s<=n+2*m+bad
    assert 3*(n-m)<=5*(n-s)


def main():
    n_atlas=n_sub=0
    counts=Counter()
    for g in nx.graph_atlas_g():
        m,s=matching_parameters(g)
        gamma,rho=subdivision_parameters(g)
        assert (gamma,rho)==(len(g)-m,len(g)-s)
        n_atlas+=1
        if max(dict(g.degree()).values(),default=0)<=3:
            subcubic_check(g,m,s)
            n_sub+=1
            for rule,R,L,K in reductions(g):
                check_reduction(g,rule,R,L,K); counts[rule]+=1
    rng=random.Random(58246)
    for n in range(8,19):
        for trial in range(100):
            g=nx.empty_graph(n)
            E=list(combinations(range(n),2)); rng.shuffle(E)
            for v,w in E:
                if g.degree(v)<3 and g.degree(w)<3 and rng.random()<0.45:
                    g.add_edge(v,w)
            m,s=matching_parameters(g)
            subcubic_check(g,m,s)
            for rule,R,L,K in reductions(g):
                check_reduction(g,rule,R,L,K); counts[rule]+=1
    # Cubic residual arithmetic; beyond n=18 the continuous bound suffices.
    for n in range(4,10002,2):
        if n==6:
            continue
        assert 3*((5*n+6)//12)<=n+2*((n+5)//6)
    print('atlas arbitrary subdivision identity:', n_atlas)
    print('atlas subcubic theorem:', n_sub)
    print('random subcubic theorem:', 1100)
    print('local reduction certificates:', dict(sorted(counts.items())), 'total',sum(counts.values()))
    print('cubic integer diagnostics passed')


if __name__=='__main__':
    main()
