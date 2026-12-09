#!/usr/bin/env python3
"""Exact finite diagnostics for the weighted-tree product construction.

Uses literal cube labels, BFS distances, and all pairwise rooted-majority tests.
It is not a finite proof of the all-size lower bound.
"""
from collections import deque
from itertools import product
import random


def pop(x):
    return x.bit_count()


def maj(a,b,c):
    return (a&b)|(a&c)|(b&c)


def factor(edges):
    """Tree vertices numbered by growth, edges=(parent, weight)."""
    n=len(edges)+1
    roots=[0]*n
    width=0
    base={0}
    segments=[]
    by_vertex=[[] for _ in range(n)]
    heavy=two=0
    dh=[0]*n
    d2=[0]*n
    b0=1
    for v,(u,w) in enumerate(edges,1):
        assert 0<=u<v and w>=1
        a=roots[u]
        allbits=((1<<w)-1)<<width
        roots[v]=a|allbits
        b0+=2*w-1
        if w==1:
            base.add(roots[v]); width+=1; continue
        heavy+=1; dh[u]+=1; dh[v]+=1
        if w==2:
            two+=1; d2[u]+=1; d2[v]+=1
        def label(i,j):
            return a|(((1<<i)-1)<<width)|(j<<(width+w-1))
        base.update(label(i,j) for i in range(w) for j in (0,1))
        L={label(0,0),label(0,1),label(1,1)}
        R={label(w-2,0),label(w-1,0),label(w-1,1)}
        p=len(segments); segments.extend((L,R))
        if w==2:
            by_vertex[u].append((p,p+1)); by_vertex[v].append((p,p+1))
        else:
            by_vertex[u].append((p,None)); by_vertex[v].append((p+1,None))
        width+=w
    parent=list(range(len(segments)))
    def find(a):
        while parent[a]!=a:
            parent[a]=parent[parent[a]]; a=parent[a]
        return a
    def union(a,b):
        a,b=find(a),find(b)
        if a!=b: parent[b]=a
    for inc in by_vertex:
        for k in (0,1):
            items=[p[k] for p in inc if p[k] is not None]
            for i in items[1:]: union(items[0],i)
    groups={}
    for i,seg in enumerate(segments): groups.setdefault(find(i),set()).update(seg)
    fibers=list(groups.values())
    c=heavy-sum(max(0,d-1) for d in dh)
    a= sum(max(0,d-1) for d in d2)
    D=5*heavy+c-a
    assert len(base)==b0 and sum(map(len,fibers))==D
    return width,base,set(roots),fibers,b0,D


def host(trees,rng):
    ff=[factor(t) for t in trees]
    shift=[]; width=0
    for w,*_ in ff: shift.append(width); width+=w
    def pack(xs): return sum(x<<d for x,d in zip(xs,shift))
    H={pack(xs) for xs in product(*(sorted(f[1]) for f in ff))}
    S={pack(xs) for xs in product(*(sorted(f[2]) for f in ff))}
    F=set(H); q=width
    for i,f in enumerate(ff):
        for seg in f[3]:
            pos=[rng.choice(sorted(t[1])) for t in ff]
            for x in seg:
                pos[i]=x; F.add(pack(pos)|(1<<q))
            q+=1
    expected=1
    for f in ff: expected*=f[4]
    expected+=sum(f[5] for f in ff)
    assert len(F)==expected
    return F,S,q


def verify(F,S,d):
    arr=sorted(F)
    adj={x:[x^(1<<i) for i in range(d) if (x^(1<<i)) in F] for x in F}
    for a in arr:
        dist={a:0}; q=deque([a])
        while q:
            x=q.popleft()
            for y in adj[x]:
                if y not in dist: dist[y]=dist[x]+1; q.append(y)
        assert len(dist)==len(F)
        assert all(dist[x]==pop(x^a) for x in arr)
    found=set()
    for p in arr:
        X=[x^p for x in arr]; Q=set(X)
        if all((x&y) in Q for i,x in enumerate(X) for y in X[:i]): found.add(p)
    assert found==S, (found,S)


def closure(seed,roots):
    F=set(seed)
    while True:
        arr=list(F)
        new={maj(r,x,y) for r in roots for i,x in enumerate(arr) for y in arr[:i]}
        if new<=F: return F
        F.update(new)


def factorization_tests(rng):
    # Neither factor has a complementary pair of root labels.
    R={x|(y<<3) for x in (0,1,2,4) for y in (0,1,2,4)}
    count=0
    for _ in range(120):
        F=closure(rng.sample(range(64),rng.randrange(1,7)),R)
        A={x&7 for x in F}; B={x>>3 for x in F}
        assert F=={a|(b<<3) for a in A for b in B}
        count+=1
    return count


def rigidity_tests():
    """All labelled ideal lattices of forward-edge posets on <=5 elements.
    Test the exact two rank-two constraints premise directly, without relying on
    the two-chain proof. Every finite poset has a topological ordering.
    """
    lattices=0; extremal=0; checks=0
    for w in range(2,6):
        pairs=[(a,b) for a in range(w) for b in range(a+1,w)]
        seen=set()
        for mask in range(1<<len(pairs)):
            rel=[p for j,p in enumerate(pairs) if mask>>j&1]
            H=frozenset(x for x in range(1<<w)
                        if all(not(x>>b&1) or x>>a&1 for a,b in rel))
            if H in seen: continue
            seen.add(H); lattices+=1
            if len(H)!=2*w: continue
            if any(sum(pop(x)==k for x in H)!=2 for k in range(1,w)): continue
            full=(1<<w)-1
            constraints=[]
            # a,b free bits, chain l,l+a,l+a+b; missing corner is l+b.
            for a in range(w):
                for b in range(w):
                    if a==b: continue
                    for l in H:
                        if l>>a&1 or l>>b&1: continue
                        chain={l,l|(1<<a),l|(1<<a)|(1<<b)}
                        if chain<=H:
                            fail={p for p in H if p>>b&1 and not(p>>a&1)}
                            if fail: constraints.append((a,b,l,fail))
            valid=False
            for i,c in enumerate(constraints):
                for d in constraints[:i]:
                    checks+=1
                    if c[3]|d[3] != set(H)-{0,full}: continue
                    valid=True
                    # Some coordinate is independent and remaining bits are a chain.
                    assert any(len({x & ~(1<<j) for x in H})==w and
                               all((x^(1<<j)) in H for x in H) and
                               all((x&y)==x or (x&y)==y
                                   for x in {z&~(1<<j) for z in H}
                                   for y in {z&~(1<<j) for z in H})
                               for j in range(w)), (w,H,c,d)
            if valid: extremal+=1
    return lattices,extremal,checks


def main():
    rng=random.Random(11020261208)
    cases=[]
    # Full cubes with weights and arbitrary localization positions.
    for k in range(1,4):
        for ws in product(range(1,5),repeat=k):
            if sum(ws)>9: continue
            cases.append([[(0,w)] for w in ws])
    # Branching mixed trees, products with paths and singleton factors.
    for _ in range(80):
        ts=[]
        for _ in range(rng.randrange(1,4)):
            n=rng.randrange(1,4)
            ts.append([(rng.randrange(v),rng.randrange(1,4)) for v in range(1,n)])
        if sum(sum(w for _,w in t) for t in ts)>10: continue
        cases.append(ts)
    cases.extend([[[(0,2),(0,3),(0,1)],[(0,2)]],
                  [[(0,2),(1,1),(2,2)],[(0,3)]],
                  [[],[]]])
    vertices=0; max_n=0
    for ts in cases:
        F,S,d=host(ts,rng)
        verify(F,S,d); vertices+=len(F); max_n=max(max_n,len(F))
    f=factorization_tests(rng)
    lattices,extremal,checks=rigidity_tests()
    print(f"PASS constructions={len(cases)} total_vertices={vertices} max_order={max_n}")
    print(f"PASS factorization_closures={f} noncomplementary_product_roots")
    print(f"PASS poset_lattices={lattices} extremal_ladders={extremal} constraint_pairs={checks}")

if __name__=='__main__': main()
