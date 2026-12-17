#!/usr/bin/env python3
"""Independent exact regression for cotree pair-deletion and sharp orders.

No numerical genus computations: Xuong deficiency is the minimum over all
spanning trees of the number of odd cotree edge components.
Parallel edges are distinct occurrences. Loops count twice in degree.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations, product


def edges_cubic(n, loops=True):
    """All labelled cubic multigraphs, each once, by residual degree."""
    def visit(i, deg, es):
        if i == n:
            if not any(deg):
                yield tuple(es)
            return
        k = deg[i]
        for l in range(1 + (k // 2 if loops else 0)):
            q = k - 2*l
            for ns in combinations_with_replacement(range(i+1, n), q):
                c = Counter(ns)
                if any(c[j] > deg[j] for j in c):
                    continue
                ds = deg[:]
                ds[i] = 0
                for j, a in c.items():
                    ds[j] -= a
                yield from visit(i+1, ds, es + [(i, i)]*l + [(i,j) for j in ns])
    yield from visit(0,[3]*n,[])


def connected(n, es):
    if n == 0:
        return False
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    for u,v in es:
        p[root(u)] = root(v)
    return len({root(v) for v in range(n)}) == 1


def signature(n, es):
    # Sort positive edge-component sizes of the edge subgraph.
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    for u,v in es:
        p[root(u)] = root(v)
    return tuple(sorted(Counter(root(u) for u,v in es).values()))


def spectra(n, es):
    """All possible (odd count, heavy-odd flag, heavy-even flag)."""
    out = Counter()
    ne = len(es)
    for t in combinations(range(ne),n-1):
        if not connected(n,[es[i] for i in t]):
            continue
        s = set(t)
        z = signature(n,[e for i,e in enumerate(es) if i not in s])
        out[(sum(x%2 for x in z),any(x>=3 and x%2 for x in z),
             any(x>=4 and x%2==0 for x in z))] += 1
    return out


def delete_pair(n,es,u,v):
    rest = [w for w in range(n) if w not in (u,v)]
    ids = {w:i for i,w in enumerate(rest)}
    return tuple((ids[x],ids[y]) for x,y in es if x in ids and y in ids)


def good_pairs(n, es):
    ct = Counter(es)
    for i,(u,v) in enumerate(es):
        if u == v or ct[u,v] != 1:
            continue
        if not connected(n,es[:i]+es[i+1:]):
            continue
        h = delete_pair(n,es,u,v)
        if connected(n-2,h):
            yield i,h


def xi(n, es):
    return min(d for d,_,_ in spectra(n,es))


def verify_formula(n, es):
    s = spectra(n,es)
    assert s
    base = min(d for d,_,_ in s)
    assert all((d-base)%2==0 for d,_,_ in s)
    candidates = [d-1 for d,o,e in s if o] + [d+1 for d,o,e in s if e]
    actual = [xi(n-2,h) for _,h in good_pairs(n,es)]
    assert min(candidates, default=None) == min(actual,default=None),(n,es,s,actual)
    assert all(d >= base-1 for d in actual)
    assert (base-1 in actual) == any(d==base and o for d,o,e in s)
    assert any(d<=base+1 for d in actual) == any((d==base and (o or e)) or (d==base+2 and o) for d,o,e in s)


def mapped(es, p):
    return tuple(sorted(tuple(sorted((p[u],p[v]))) for u,v in es))


def iso_reps(n, loops=True):
    seen=set()
    ps=list(permutations(range(n)))
    for es in edges_cubic(n,loops):
        if es in seen or not connected(n,es):
            continue
        seen.update(mapped(es,p) for p in ps)
        yield es


def potential_pairs(n, es):
    """Potential heavy pairs by independent tree-complement partitions."""
    out=set()
    for j in combinations(range(n),(n+2)//4):
        J=set(j); A=[v for v in range(n) if v not in J]
        if any(u in J and v in J for u,v in es):
            continue
        idx={v:i for i,v in enumerate(A)}
        ae=[(idx[u],idx[v]) for u,v in es if u in idx and v in idx]
        if len(ae)!=len(A)-1 or not connected(len(A),ae):
            continue
        for v in A:
            neigh=[]
            for i,(x,y) in enumerate(es):
                if x==v and y in J:
                    neigh.append((i,y))
                if y==v and x in J:
                    neigh.append((i,x))
            for (i,u),(k,w) in combinations(neigh,2):
                if u!=w:
                    out.add(frozenset((i,k)))
    return out


def canonical_marks(n,es,ds):
    """Canonical marked multigraph, distinguishing multiplicities but not labels."""
    me=tuple(es[i] for i in ds)
    autos=[p for p in permutations(range(n)) if mapped(es,p)==es]
    return min(mapped(me,p) for p in autos)


def subdivide(n,es,ds):
    out=[]
    v=n
    for i,(u,w) in enumerate(es):
        if i in ds:
            out.extend([(min(u,v),max(u,v)),(min(w,v),max(w,v))]); v+=1
        else:
            out.append((u,w))
    return v,tuple(sorted(out))


def core_tests():
    records=[]
    for es in iso_reps(6,False):
        if any(not connected(6,es[:i]+es[i+1:]) for i in range(len(es))):
            continue
        s=spectra(6,es)
        if not any(d==0 for d,_,_ in s):
            continue
        pairs=potential_pairs(6,es)
        remov=set(i for i,h in good_pairs(6,es) if xi(4,h)==1)
        assert set().union(*pairs)<=remov
        assert any(p.isdisjoint(q) for p,q in combinations(pairs,2))
        # Marking an edge means subdividing it once.  Even cotrees of the
        # attached 3-vertex bridge branches have two edges and cannot be heavy.
        types={}
        for ds0 in combinations(range(len(es)),2):
            ds=set(ds0)
            expected=all(ds&p for p in pairs)
            nb,eb=subdivide(6,es,ds)
            z=spectra(nb,eb)
            assert min(d for d,_,_ in z)==0
            assert not any(d==0 and e for d,o,e in z)==expected
            if expected and remov-ds:
                types.setdefault(canonical_marks(6,es,ds),ds0)
        # The marked tight witness requires every removable edge marked.
        # For minimum order 22 we need exactly four removable occurrences.
        if len(remov)==4:
            nb,eb=subdivide(6,es,remov)
            z=spectra(nb,eb)
            assert min(d for d,_,_ in z)==0
            assert not any((d==0 and e) or (d==2 and o) for d,o,e in z)
        digons=sum(k==2 for k in Counter(es).values())
        records.append((digons,len(remov),len(pairs),len(types),es,types))
    assert len(records)==4,records
    assert sorted((d,r,t) for d,r,p,t,_,_ in records)==[(0,9,0),(0,9,0),(1,7,1),(2,4,2)]
    for d,r,p,t,es,types in records:
        print('core:',d,'digons;',r,'removable;',p,'potential pairs;',t,'order-14 types;',es)
        for mark in sorted(types):
            print('  marked:',mark)
    print('order-14 isomorphism types:',sum(z[3] for z in records))
    print('order-22 tight non-dipole types:',sum(z[1]==4 for z in records))


def main():
    counts=[]
    for n in (2,4,6):
        reps=list(iso_reps(n))
        for es in reps:
            verify_formula(n,es)
        counts.append(len(reps))
    print('all connected cubic multigraphs, including loops, n=2,4,6:',counts)
    # Additional deterministic random multigraphs including larger orders.
    import random
    rng=random.Random(136)
    for n in (8,10):
        accepted=0
        while accepted<32:
            stubs=list(range(n))*3
            rng.shuffle(stubs)
            es=tuple(sorted(tuple(sorted((stubs[i],stubs[i+1]))) for i in range(0,3*n,2)))
            if not connected(n,es):
                continue
            verify_formula(n,es)
            accepted+=1
    core_tests()
    print('All checks passed')


if __name__=='__main__':
    main()
