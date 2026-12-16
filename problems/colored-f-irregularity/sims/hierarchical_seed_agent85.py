#!/usr/bin/env python3
"""Exact diagnostics for separated component hierarchy, literal extension multiplicity,
and scalable forced-role star seeds. Run beside multiparent_seed_agent85.py.
No external dependencies. Finite tests are not the infinite-family proof.
"""
from collections import Counter, defaultdict
from itertools import product, permutations
from math import comb, prod
from random import Random
from multiparent_seed_agent85 import Graph, maps, copies, autos, seed_host


def quotient(F, S, Q, q):
    R = Q.copy()
    for v, c in F.colors.items():
        if v not in S.colors:
            R.colors[v] = c
    for (u, v), c in F.edges.items():
        if u not in S.colors or v not in S.colors:
            R.add(q.get(u, u), q.get(v, v), c)
    return R


def signatures(F, S, R, h, layers):
    groups = [[v for v in layers if layers[v] == d] for d in sorted(set(layers.values()))]
    result = set()
    for pp in product(*(permutations(g) for g in groups)):
        sig = {v: w for g, p in zip(groups, pp) for v, w in zip(g, p)}
        for a in autos(S):
            f = {u: h[a[u]] for u in S.colors} | sig
            if any(F.colors[u] != R.colors[f[u]] for u in F.colors):
                continue
            if any(R.edges.get(R.key(f[u], f[v])) != c for (u, v), c in F.edges.items()):
                continue
            out = {**a, **sig}
            result.add(frozenset(F.key(out[u], out[v]) for u, v in F.edges if (u in S.colors) != (v in S.colors)))
    return result


def hierarchical(F, S, Q, q, layers, rng):
    R = quotient(F, S, Q, q)
    # This explicitly checks (L) for small examples, rather than assuming it.
    for h in maps(F, R, injective=False):
        assert all(h[u] in Q.colors for u in S.colors)
        assert all(layers.get(h[u]) == d for u, d in layers.items())
    outside = sorted(layers, key=lambda u: (layers[u], u))
    n = 1 << len(outside)
    H = Graph({}, F.directed)
    proj, comp, seedcopies = {}, {}, []
    for i in range(n):
        # Alternate one extra clone: makes weighted component totals nonconstant.
        G, fs = seed_host(S, Q, q, rng, complete=(i % 3 == 0), minimum=1 + (i % 2))
        shift = len(H.colors)
        H.colors.update({v+shift: c for v, c in G.colors.items()})
        for (u, v), c in G.edges.items():
            H.add(u+shift, v+shift, c)
        for u, ff in fs.items():
            for v in ff:
                proj[v+shift] = u
                comp[v+shift] = i
        for (vv, ee), emb in copies(S, G).items():
            seedcopies.append((i, {u:v+shift for u,v in emb.items()}, frozenset((u+shift,v+shift) for u,v in ee)))
    # Each prototype has one vertex per block of a strictly nested partition.
    clone = {}
    for t, u in enumerate(outside, 1):
        clone[u] = []
        for j in range(0,n,1<<t):
            v = len(H.colors)
            H.colors[v] = F.colors[u]
            proj[v] = u
            clone[u].append(v)
            comp[v] = frozenset(range(j,j+(1<<t)))
    for (u,v), c in R.edges.items():
        if u in Q.colors and v in Q.colors:
            continue
        for x in [a for a in H.colors if proj[a] == u]:
            for y in [a for a in H.colors if proj[a] == v]:
                bx, by = comp[x], comp[y]
                bx = frozenset((bx,)) if isinstance(bx,int) else bx
                by = frozenset((by,)) if isinstance(by,int) else by
                if bx <= by or by <= bx:
                    H.add(x,y,c)
    expect = set()
    multiplicities = Counter()
    weights = Counter()
    for i, emb, ee in seedcopies:
        h = {u:proj[v] for u,v in emb.items()}
        sigs = signatures(F,S,R,h,layers)
        multiplicities[len(sigs)] += 1
        ext = dict(emb)
        for t,u in enumerate(outside,1):
            ext[u] = clone[u][i//(1<<t)]
        vv = frozenset(ext.values())
        ed = ee | frozenset(H.key(ext[u],ext[v]) for u,v in F.edges if u not in S.colors and v not in S.colors)
        for sg in sigs:
            key = vv, ed | frozenset(H.key(ext[u],ext[v]) for u,v in sg)
            assert key not in expect
            expect.add(key)
            for v in vv: weights[v] += 1
    actual = set(copies(F,H))
    assert actual == expect, (len(actual),len(expect),len(actual-expect),len(expect-actual))
    assert Counter(v for vv,_ in actual for v in vv)==weights
    return len(H.colors),len(seedcopies),len(actual),multiplicities


def tree_case(edges, Sverts, q, colors, layers, rng):
    F = Graph(dict(enumerate(colors)), directed=True)
    for e in edges:
        u,v,*c=e;F.add(u,v,c[0] if c else 0)
    S = F.induced(Sverts)
    Q = Graph({q[u]:S.colors[u] for u in S.colors}, True)
    for (u,v),c in S.edges.items():Q.add(q[u],q[v],c)
    return hierarchical(F,S,Q,q,layers,rng)


def star2(B,d,a):
    # d and all marker degrees are 3 modulo 4; B is a sufficiently large power of two.
    e0=3 if d!=3 else 7
    M=B+((d*pow(e0,-1,B))%B)
    e=[B*a+e0+B*t for t in range(M)]
    assert (sum(e)-d)%B==0
    m=(sum(e)-d)//B
    res=e.copy()
    groups=[list(range(d))]
    for t in groups[0]:res[t]-=1
    assert max(res)<=m and min(res)>=0
    for _ in range(m):
        chosen=sorted(range(M),key=lambda t:(-res[t],t))[:B]
        assert min(res[t] for t in chosen)>0
        for t in chosen:res[t]-=1
        groups.append(chosen)
    assert not any(res)
    center=[comb(d+B*i,2) for i in range(m+1)]+[comb(x,2) for x in e]
    leaf=[];W=0
    for j in range(m,-1,-1):
        W+=d+B*j-1
        leaf.extend(W+e[t]-1 for t in groups[j])
    allw=center+leaf
    assert len(set(allw))==len(allw) and min(allw)==comb(d,2)
    assert sum(leaf)==2*sum(center)
    return len(allw),min(allw)


def one_type(a,r,u):
    L=r+u+3
    da=[i+r-1+(i>r)+u for i in range(1,a+1)]
    b=a*(a+1)//2+sum(a-k for k in range(1,L+1))+r+u
    pseq=range(L+2,L+u+2)
    db=[]
    for j in range(1,a+1):
        omitted=a-j+1+r*(j==1)+sum((a-k) if j<=k else 1 for k in range(1,L+1))+sum(j<=p for p in pseq)
        db.append(b-omitted)
    wa=[comb(x-1,r-1) for x in da];wb=[comb(x-1,r-1) for x in db]
    TA,TB=sum(wa),sum(wb)
    C=[comb(x,r) for x in da+db]
    D=[TB-wb[j]+wa[i] for i in range(a) for j in range(i+1)]
    D.extend(TB-sum(wb[:k])-wb[j] for k in range(1,L+1) for j in range(k,a))
    D.extend(TB-wb[0]+TA-wa[i] for i in range(r))
    D.extend(TB-sum(wb[:p])+TA for p in pseq)
    assert len(D)==b and sum(D)==r*sum(C)
    assert len(set(C+D))==len(C+D) and min(C+D)==comb(r+u,r)
    return len(C+D),min(C+D)


def mixed(a,rs,sizes,u):
    h,r=len(rs),sum(rs);L=r;M=8*r
    N=sum(sizes); offsets=[sum(sizes[:t]) for t in range(h)]
    ls=[[rt-1+(i*(n-rt+1)+a-1)//a for i in range(1,a+1)] for rt,n in zip(rs,sizes)]
    bs=[sum(l)+sum(n-k for k in range(1,L+1))+a+(M*(N-sizes[0]) if t==0 else 0)+u
        for t,(l,n) in enumerate(zip(ls,sizes))]
    ps=list(range(L+2,L+u+2))
    assert max(ps)<=min(N-sizes[0],*sizes[1:])
    ds=[[ls[t][i]+(i+1+(N-sizes[0])*(i>=a-M) if t==0 else 1)+u for t in range(h)] for i in range(a)]
    for t,n in enumerate(sizes):
        for j in range(1,n+1):
            row=bs.copy()
            row[t]-=sum(x>=j for x in ls[t])+sum(n-k if j<=k else 1 for k in range(1,L+1))+a
            if t>0:
                row[0]-=M*(N-offsets[t]-j+1)+sum(offsets[t]+j-sizes[0]<=p for p in ps)
                row[t]-=sum(j<=p for p in ps)
            ds.append(row)
    C=[prod(comb(d,rt) for d,rt in zip(row,rs)) for row in ds]
    seen=set(C);assert len(seen)==len(C)
    for t,n in enumerate(sizes):
        w=[comb(row[t]-1,rs[t]-1)*prod(comb(row[k],rs[k]) for k in range(h) if k!=t) for row in ds]
        A=w[:a]; B=w[a:]; B0=B[offsets[t]:offsets[t]+n];TA,TB=sum(A),sum(B)
        P=[0]
        for v in B0:P.append(P[-1]+v)
        count=total=0
        def add(v):
            nonlocal count,total
            assert v>0 and v not in seen,('collision',t,v)
            seen.add(v);count+=1;total+=v
        for i,k in enumerate(ls[t]):
            for j in range(k):add(TB-B0[j]+A[i])
        for k in range(1,L+1):
            for j in range(k,n):add(TB-P[k]-B0[j])
        Z=TB-P[-1]
        if t==0:
            suf=TA
            for v in A:add(Z+suf);suf-=v
            omitted=0
            for b in B[n:]:
                omitted+=b
                for x in A[a-M:]:add(TB-omitted+x)
            for p in ps:add(TB-sum(B[n:n+p])+TA)
        else:
            for x in A:add(Z+x)
            for p in ps:add(TB-P[p]+TA)
        assert count==bs[t] and total==rs[t]*sum(C)
    assert len(seen)==a+N+sum(bs) and min(seen)>=prod(comb(rt+u,rt) for rt in rs)
    return len(seen),min(seen)


def main():
    rng=Random(8514033)
    cases=[]
    # Repeated children, with asymmetric descendant profiles and all colors equal.
    cases.append(tree_case([(0,1),(0,2),(1,3)],{0,1,2},{0:0,1:1,2:1},[0]*4,{3:1},rng))
    cases.append(tree_case([(0,1),(0,2),(1,3),(2,4)],{0,1,2},{0:0,1:1,2:1},[0]*5,{3:1,4:1},rng))
    cases.append(tree_case([(0,1),(1,2),(1,3),(2,4)],{1,2,3},{1:1,2:2,3:2},[0]*5,{0:1,4:2},rng))
    cases.append(tree_case([(0,1),(0,2),(0,3),(1,4),(1,5),(2,6)],{0,1,2,3},{0:0,1:1,2:1,3:1},[0]*7,{4:1,5:1,6:1},rng))
    # A two-parent layered DAG and incompatible predecessors from repeated seed leaves.
    cases.append(tree_case([(0,1),(0,2),(1,3),(2,3),(1,4)],{0,1,2},{0:0,1:1,2:1},[0]*5,{3:1,4:1},rng))
    cases.append(tree_case([(0,1),(0,2),(1,3),(2,4),(1,5),(2,5)],{0,1,2},{0:0,1:1,2:1},[0]*6,{3:1,4:1,5:1},rng))
    # Layer palettes; many predecessor patterns, arbitrary edge colors and directions.
    for _ in range(12):
        F=Graph({0:0,1:1,2:2,3:3,4:3,5:3},False)
        F.add(0,1);F.add(1,2);F.add(0,2)
        for v in (3,4,5):
            for w in rng.sample([0,1,2],rng.randrange(1,4)): F.add(w,v,rng.randrange(2))
        if rng.randrange(2):F.add(3,5,1)
        S=F.induced([0,1,2]);Q=S.copy()
        cases.append(hierarchical(F,S,Q,{u:u for u in S.colors},{3:1,4:1,5:1},rng))
    counts=Counter()
    for _,_,_,c in cases: counts.update(c)
    print('HIERARCHY PASS',len(cases),'cases',sum(x[0] for x in cases),'vertices',sum(x[1] for x in cases),'seed copies',sum(x[2] for x in cases),'literal extensions',dict(counts))
    c2=[star2(B,d,150) for B,d in [(32,3),(32,7),(32,15),(32,27),(64,35),(64,59)]]
    c3=[one_type(a,r,u) for r in (3,4,5) for u in (1,3,7) for a in (500,800)]
    print('MINIMUM PASS',len(c2),'r=2 cases',sum(n for n,_ in c2),'vertices', [m for _,m in c2])
    print('MINIMUM PASS',len(c3),'one-type r>=3 cases',sum(n for n,_ in c3),'vertices', [m for _,m in c3])
    c4=[mixed(4608,[2,1],[384,8],u) for u in (1,3)]
    print('MINIMUM PASS',len(c4),'mixed-type cases',sum(n for n,_ in c4),'vertices', [m for _,m in c4])

if __name__=='__main__':main()
