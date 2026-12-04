#!/usr/bin/env python3
"""Exact diagnostics for the common vertical pivot and separating pentagon."""
from root_relative_shelling_agent22 import faces, comps, add, cm2, greedy, conn, rooted_order
from itertools import combinations
import random


def shell(F, P, Aorder):
    F=set(F); P=set(P); A={f for f in F if not P.intersection(f)}
    V=set(); E=set(); order=[]
    assert A and set(Aorder)==A
    for f in Aorder: add(f,V,E,order)
    assert all(v in V|P for f in F for v in f)
    assert all(set(e)&P or e in E for e in faces(F,2))
    T={e for e in faces(F,2) if set(e)<=P}
    roots={v for f in F for v in f if v in P}
    R=F-A
    for C in comps(roots,T):
        Tc={e for e in T if set(e)<=C}
        fs={f for f in R if C.intersection(f)}
        H={f for f in fs if len(P.intersection(f))==1}
        if len(Tc)==len(C)-1:
            first=min(H)
            add(first,V,E,order); fs.remove(first); R.remove(first)
        else:
            u=next((u for u in sorted(V-P)
                    if all(tuple(sorted((*e,u))) in fs for e in Tc)),None)
            if u is None:return None
            first=min(f for f in H if u in f)
            add(first,V,E,order); fs.remove(first); R.remove(first)
            active=set(first)&P
            edges=set(Tc)
            while edges:
                e=min(e for e in edges if active.intersection(e))
                f=tuple(sorted((*e,u)))
                add(f,V,E,order);fs.remove(f);R.remove(f)
                active.update(e);edges.remove(e)
            assert active==C
        # All root-only facets in this component can now be appended.
        for f in sorted(fs):
            if set(f)<=P:
                add(f,V,E,order);fs.remove(f);R.remove(f)
        while fs:
            f=next((f for f in sorted(fs) if any(len(set(e)&P)==1 and e in E for e in combinations(f,2))),None)
            assert f is not None, (F,P,fs)
            add(f,V,E,order);fs.remove(f);R.remove(f)
    assert not R and set(order)==F and len(order)==len(F)
    return order


def abstract_tests():
    rng=random.Random(222)
    count=0
    for k in (3,4,5,6):
      for _ in range(2500):
        n=k+rng.randrange(3,8); P=set(range(k)); U=set(range(k,n))
        u=k
        F={f for f in combinations(range(n),3) if rng.random()<.54}
        A={f for f in F if not set(f)&P}
        if not A: continue
        # Enforce outside-face premise and add common pivot triangles.
        ae=faces(A,2); av={v for f in A for v in f}
        F={f for f in F if set(f)<=av|P and all(set(e)&P or e in ae for e in combinations(f,2))}
        if u not in av:continue
        T={e for e in faces(F,2) if set(e)<=P}
        F.update(tuple(sorted((*e,u))) for e in T)
        ao=greedy(A)
        if ao is None or not cm2(F):continue
        assert shell(F,P,ao) is not None
        count+=1
    return count


def girth5(G):
    return all(not G[v]&G[w] for v in G for w in G[v]) and all(len(G[v]&G[w])<=1 for v,w in combinations(G,2))


def base(G,Q):
    K=set(G)-Q
    return {f for f in combinations(sorted(K),3)
            if conn(G,K-set(f)) and all(G[q]&(K-set(f)) for q in Q)}


def cycle_case(G,C):
    H=set(G)-C
    # Select a non-cut outside vertex u, choose the edge incident with its
    # unique cycle neighbor, and obtain all three pivot triangles.
    Gcomps=comps(H,{(v,w) for v in H for w in G[v]&H if v<w})
    assert len(Gcomps)==2 and all(len(c)>=5 for c in Gcomps)
    W=min(Gcomps,key=min)
    u=min(v for v in W if conn(G,W-{v}))
    c=min(G[u]&C) if G[u]&C else min(C)
    Q={c,min(G[c]&C)}; P=C-Q; K=set(G)-Q
    assert conn(G,K)
    F=base(G,Q)
    assert all(tuple(sorted((*e,u))) in F for e in combinations(P,2))
    A={f for f in F if not set(f)&P}
    assert A
    if not cm2(F):return False
    ao=rooted_order(G,K,P,A)
    assert shell(F,P,ao) is not None
    return True


def pentagon_tests():
    rng=random.Random(5651); passed=0; total=0
    for _ in range(300):
        # Two outside components of paths or cycles. Attach five distinct
        # well-spaced sites on each to the pentagon in random bijection.
        a=rng.randrange(9,17); b=rng.randrange(9,17); n=5+a+b
        G={v:set() for v in range(n)}
        def add_edge(v,w):G[v].add(w);G[w].add(v)
        for i in range(5):add_edge(i,(i+1)%5)
        for L,m in ((5,a),(5+a,b)):
            for i in range(L,L+m-1):add_edge(i,i+1)
            if rng.randrange(2):add_edge(L,L+m-1)
            sites=sorted(rng.sample(range(L,L+m),5));rng.shuffle(sites)
            for i,v in enumerate(sites):add_edge(i,v)
        if min(map(len,G.values()))<2 or not girth5(G):continue
        total+=1
        passed+=cycle_case(G,set(range(5)))
    return total,passed


if __name__=='__main__':
    print('abstract common-pivot CM cases:',abstract_tests(),flush=True)
    print('separating pentagon graphs / CM bases:',pentagon_tests(),flush=True)


def shortest_cycle(G):
    best=None
    for a in G:
      for b in G[a]:
        if a>=b:continue
        q=[a]; par={a:None}
        for v in q:
            if v==b:break
            for w in G[v]:
                if {v,w}=={a,b} or w in par:continue
                par[w]=v;q.append(w)
        if b not in par:continue
        P=[];v=b
        while v is not None:P.append(v);v=par[v]
        if best is None or len(P)<len(best):best=P
    return best


def min3_case(G):
    D=shortest_cycle(G); C=set(D); H=set(G)-C
    assert len(D)>=6 and all(3<=len(G[v])<=4 for v in G)
    hc=comps(H,{(v,w) for v in H for w in G[v]&H if v<w})
    choices=[u for W in hc for u in W if conn(G,W-{u})
             and (not G[u]&C or all(len(G[c])==4 for c in G[u]&C))]
    assert choices
    u=min(choices); c=min(G[u]&C) if G[u]&C else min(C)
    Q={c,min(G[c]&C)}; P=C-Q; K=set(G)-Q
    assert conn(G,K)
    F=base(G,Q); A={f for f in F if not set(f)&P}
    assert A
    T={e for e in faces(F,2) if set(e)<=P}
    assert all(tuple(sorted((*e,u))) in F for e in T)
    if not cm2(F):return False
    assert shell(F,P,rooted_order(G,K,P,A)) is not None
    return True


def projective_plane(q):
    import itertools
    # Nonzero vectors modulo scalar, normalized by first nonzero coordinate.
    P=[v for v in itertools.product(range(q),repeat=3)
       if any(v) and next(x for x in v if x)!=0 and next(x for x in v if x)==1]
    n=len(P);G={v:set() for v in range(2*n)}
    for i,a in enumerate(P):
      for j,b in enumerate(P):
        if sum(x*y for x,y in zip(a,b))%q==0:
            G[i].add(n+j);G[n+j].add(i)
    return G


def min3_tests():
    rng=random.Random(6321); graphs=[projective_plane(2),projective_plane(3)]
    for _ in range(18):
        G=projective_plane(3);es=[(v,w) for v in G for w in G[v] if v<w];rng.shuffle(es)
        for v,w in es:
            if len(G[v])==len(G[w])==4 and rng.random()<.5:
                G[v].remove(w);G[w].remove(v)
        if conn(G,set(G)):graphs.append(G)
    return len(graphs),sum(min3_case(G) for G in graphs)


if __name__=='__main__':
    print('min-degree-three girth>=6 graphs / CM bases:',min3_tests(),flush=True)
