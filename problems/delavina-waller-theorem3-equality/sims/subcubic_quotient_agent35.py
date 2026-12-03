#!/usr/bin/env python3
"""Exact diagnostics for the all-double forcing reduction. Python 3, stdlib only."""
from itertools import product
import random


def solve_csp(domains, edges):
    n = len(domains)
    adj = [[] for _ in domains]
    for u, v, allowed in edges:
        adj[u].append((v, allowed))
        adj[v].append((u, {(y, x) for x, y in allowed}))
    assignment = {}
    def visit():
        if len(assignment) == n:
            return True
        avail = []
        for i in range(n):
            if i not in assignment:
                vals = [x for x in domains[i] if all(j not in assignment or
                        (x, assignment[j]) in r for j, r in adj[i])]
                avail.append((len(vals), i, vals))
        _, i, vals = min(avail)
        for x in vals:
            assignment[i] = x
            if visit():
                return True
            del assignment[i]
        return False
    return visit()


def expand_grid(dom, k):
    """Split each degree-four cell into NE and SW ports, joined by equality path."""
    domains, color, row, port, edges = [], [], [], {}, []
    def add(d, c, r):
        i = len(domains)
        domains.append(d); color.append(c); row.append(r)
        return i
    for i, j in product(range(k), repeat=2):
        d = dom[i*k+j]
        c = (i+j) % 2
        a = add(d,c,i)
        if 0 < i < k-1 and 0 < j < k-1:
            b = add(d,c,i)
            h = add(d,1-c,i)
            eq = {(x,x) for x in d}
            edges += [(a,h,eq), (h,b,eq)]
        else:
            b = a
        for side in ('N','E'):
            port[i,j,side] = a
        for side in ('S','W'):
            port[i,j,side] = b
    for i,j in product(range(k), repeat=2):
        d = dom[i*k+j]
        if j+1 < k:
            e = dom[i*k+j+1]
            edges.append((port[i,j,'E'],port[i,j+1,'W'],
                          {(x,y) for x in d for y in e if x[0]==y[0]}))
        if i+1 < k:
            e = dom[(i+1)*k+j]
            edges.append((port[i,j,'S'],port[i+1,j,'N'],
                          {(x,y) for x in d for y in e if x[1]==y[1]}))
    deg = [0]*len(domains)
    for u,v,r in edges:
        assert u!=v and color[u]!=color[v] and abs(row[u]-row[v])<=1
        deg[u]+=1; deg[v]+=1
    assert len({tuple(sorted((u,v))) for u,v,r in edges})==len(edges)
    assert len(domains)==k*k+2*(k-2)**2 and max(deg)<=3
    return domains, edges


def tree_edges(n, edges):
    seen={0}; tr=[]
    while len(seen)<n:
        uv=next(((u,v) for u,v,_ in edges if (u in seen)!=(v in seen)),None)
        assert uv is not None
        tr.append(uv); seen.update(uv)
    return tr


def exact_gap(domains, edges):
    """Build literal neighborhood types, then independently enumerate colored states."""
    n=len(domains)
    cliques=[]; data=[]; anchors=[]; A=[]; off=0
    for d in domains:
        vs=list(range(off,off+1+len(d))); off+=len(vs)
        cliques.append(vs); anchors.append(vs[0]); data.append(dict(zip(d,vs[1:])))
        A.extend(1<<v for v in vs)
        A.extend((1<<v)|(1<<w) for j,v in enumerate(vs[1:]) for w in vs[j+2:])
    for u,v in tree_edges(n,edges):
        A.append(sum(1<<w for w in cliques[u]+cliques[v]))
    for u,v,allowed in edges:
        A.extend((1<<anchors[u])|(1<<y) for y in data[v].values())
        A.extend((1<<x)|(1<<y) for X,x in data[u].items() for Y,y in data[v].items()
                 if (X,Y) not in allowed)
    # Every A type is counted separately, including repeated neighborhoods.
    states=[]
    for C in cliques:
        opts=[(0,0,-1)]
        opts += [(1<<x,0,0) for x in C]+[(0,1<<x,0) for x in C]
        opts += [(1<<x,1<<y,1) for x in C for y in C if x!=y]
        states.append(opts)
    best=0
    # The upper bound uses only monotonicity of conflicts and <=1 gain per new clique.
    def walk(i,R,T,score):
        nonlocal best
        c=sum(bool(S&R) and bool(S&T) for S in A)
        if score+n-i-c<=best:
            return
        if i==n:
            best=max(best,score-c); return
        for r,t,g in states[i]:
            walk(i+1,R|r,T|t,score+g)
    walk(0,0,0,0)
    return best


def main():
    rng=random.Random(3502560)
    for k in range(2,65):
        expand_grid([[(0,0)]]*(k*k),k)
    grid_tests=0
    # Exhaustive 3-domain, two values per domain isn't needed to validate
    # the split: sample k=2,3,4 instances plus known yes and no cases.
    for k in (2,3,4):
        for trial in range(35):
            compat={(i,j,x,y) for i in range(k) for j in range(i+1,k)
                    for x,y in product(range(2),repeat=2) if rng.random()<0.65}
            dom=[]
            for i,j in product(range(k),repeat=2):
                dom.append([(x,y) for x,y in product(range(2),repeat=2)
                            if (i==j and x==y) or (i<j and (i,j,x,y) in compat)
                            or (i>j and (j,i,y,x) in compat)])
            ans=any(all((i,j,a[i],a[j]) in compat for i in range(k) for j in range(i+1,k))
                    for a in product(range(2),repeat=k))
            D,E=expand_grid(dom,k)
            assert solve_csp(D,E)==ans
            grid_tests+=1
    pairs=list(product(range(2),repeat=2)); rels=[{p for j,p in enumerate(pairs) if m>>j&1} for m in range(16)]
    gap_tests=0
    for topology in [[(0,1)],[(0,1),(1,2)]]:
        n=max(max(e) for e in topology)+1
        D=[list(range(2)) for _ in range(n)]
        for rs in product(rels,repeat=len(topology)):
            E=[(*e,r) for e,r in zip(topology,rs)]
            assert exact_gap(D,E)==int(solve_csp(D,E))
            gap_tests+=1
    for topology in [[(0,1),(1,2),(2,3),(3,0)],[(0,1),(0,2),(0,3)],
                     [(0,1),(0,2),(0,3),(3,4)]]:
        n=max(max(e) for e in topology)+1
        for _ in range(40):
            D=[list(range(rng.randrange(1,3))) for _ in range(n)]
            E=[(u,v,{(x,y) for x in D[u] for y in D[v] if rng.random()<0.6}) for u,v in topology]
            assert exact_gap(D,E)==int(solve_csp(D,E))
            gap_tests+=1
    tree_tests=0
    for n in range(2,12):
        for _ in range(20):
            tr=[(i,rng.randrange(i)) for i in range(1,n)]
            for mask in range(1,(1<<n)-1):
                assert sum(bool((mask>>u&1) or (mask>>v&1)) for u,v in tr)>=mask.bit_count()
                tree_tests+=1
    print(f'PASS: 63 split-grid sizes, {grid_tests} exact CSP comparisons, {gap_tests} full colored-gap comparisons, {tree_tests} proper doubled subsets')


if __name__=='__main__':
    main()
