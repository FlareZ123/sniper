#!/usr/bin/env python3
"""Independent exact diagnostic: descending NBC flags and signed lex rows.
All graph operations and arithmetic are integer; no original author checker used.
"""
from itertools import combinations, permutations, product


def components(n, edges):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    for u,v in edges:
        x,y = root(u),root(v)
        if x == y:
            return None
        p[x] = y
    return tuple(root(v) for v in range(n))


def run(n, edges):
    m,d = len(edges),n-1
    trees = [B for B in combinations(range(m),d)
             if components(n,[edges[e] for e in B]) is not None]
    # Cut test: a probe's first edge crossing each tree cut must agree with it.
    cuts = []
    for C in trees:
        cc = []
        for e in C:
            p = components(n,[edges[f] for f in C if f != e])
            v = edges[e][1]
            signs = tuple(int(p[y]==p[v])-int(p[x]==p[v]) for x,y in edges)
            assert signs[e] == 1
            cc.append(signs)
        cuts.append(cc)
    def row(order):
        return tuple(int(all(next(s[e] for e in order if s[e])>0 for s in cc)) for cc in cuts)
    nbc = []
    for i,B in enumerate(trees):
        # NBC iff minimum of every descending-suffix span is its first index.
        layers, before = [],tuple(range(n))
        for e in reversed(B):
            after=components(n,[edges[f] for f in B if f>=e])
            layer=[f for f,(x,y) in enumerate(edges)
                   if after[x]==after[y] and before[x]!=before[y]]
            if min(f for f,(x,y) in enumerate(edges) if after[x]==after[y]) != e:
                break
            x,y=edges[e]
            signs={f: 1 if before[edges[f][0]]==before[x] else -1 for f in layer}
            assert signs[e]==1
            layers.append(signs)
            before=after
        else:
            assert set().union(*map(set,layers))==set(range(m))
            nbc.append((i,layers))
    duals=[]; support=[]; flag_terms=0
    for i,layers in nbc:
        # Exact cone jump: adapted basis has exactly one member in each layer.
        dual=[]
        for C in trees:
            ans=1
            for layer in layers:
                hits=[layer[e] for e in C if e in layer]
                if len(hits)!=1:
                    ans=0;break
                ans*=hits[0]
            dual.append(ans)
        # Independent check: evaluate the iterated jump via signed lex probes.
        choices=[]
        for layer in layers:
            opts=[]
            for s in (1,-1):
                reps=[e for e,z in layer.items() if z==s]
                if reps:
                    e=min(reps)
                    opts.append((s,(e,)+tuple(f for f in sorted(layer) if f!=e)))
            choices.append(opts)
        actual=[0]*len(trees)
        for terms in product(*choices):
            sign=1;order=()
            for s,seq in terms:
                sign*=s;order+=seq
            for j,a in enumerate(row(order)):
                actual[j]+=sign*a
            flag_terms+=1
        assert actual==dual
        assert [dual[j] for j,_ in nbc]==[int(i==j) for j,_ in nbc]
        duals.append(dual)
        if all(all(s==1 for s in layer.values()) for layer in layers):
            support.append(i)
    # Test all distinct ordered-tree lex rows and all basis normal forms.
    rows=set(row(order) for B in trees for order in permutations(B))
    for r in rows:
        assert sum(r[i] for i in support)==1
        reconstructed=[0]*len(trees)
        for (i,_),v in zip(nbc,duals):
            if r[i]:
                for j,a in enumerate(v):
                    reconstructed[j]+=a
        assert tuple(reconstructed)==r
    print('PASS',n,m,len(trees),len(nbc),len(rows),flag_terms,len(support),flush=True)
    return len(trees),len(nbc),len(rows),flag_terms,len(support)


def bipartite(a,b):
    return a+b,[(i,a+j) for i in range(a) for j in range(b)]


if __name__=='__main__':
    assert run(*bipartite(2,2))[:2]==(4,3)
    assert run(*bipartite(2,3))[:2]==(12,7)
    assert run(*bipartite(2,4))[:2]==(32,15)
    assert run(*bipartite(3,3))[:2]==(81,31)
    # Mixed-height hexagon: height sequence 0,1,2,3,2,1.
    run(6,[(0,1),(1,2),(2,3),(4,3),(5,4),(0,5)])
    # Two four-cycles sharing an articulation, interleaved edge order.
    run(7,[(0,1),(4,5),(2,1),(4,6),(2,3),(0,5),(0,3),(0,6)])
