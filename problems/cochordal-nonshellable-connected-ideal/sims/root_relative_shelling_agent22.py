#!/usr/bin/env python3
"""Finite diagnostics for the relative triangle-shelling theorem.
No external libraries. Tests the actual shelling, not just connectivity.
"""
from itertools import combinations
from collections import defaultdict
import random


def faces(fs, k):
    return {f for F in fs for f in combinations(F, k)}


def edge(a,b):
    return tuple(sorted((a,b)))


def comps(vs, es):
    adj = {v:set() for v in vs}
    for a,b in es:
        adj[a].add(b); adj[b].add(a)
    out=[]
    while adj:
        q=[next(iter(adj))]; comp=set(q)
        for a in q:
            for b in adj[a]:
                if b not in comp: comp.add(b); q.append(b)
        for a in comp: del adj[a]
        out.append(comp)
    return out


def rank2(cols):
    basis={}
    for a in cols:
        while a:
            j=a.bit_length()-1
            if j in basis: a ^= basis[j]
            else: basis[j]=a; break
    return len(basis)


def cm2(F):
    if not F: return False
    V={x for f in F for x in f}
    E=faces(F,2)
    if len(comps(V,E)) != 1: return False
    for v in V:
        es={tuple(x for x in f if x!=v) for f in F if v in f}
        vs={x for e in es for x in e}
        if len(comps(vs,es))!=1: return False
    ids={e:i for i,e in enumerate(sorted(E))}
    return rank2(sum(1<<ids[e] for e in combinations(f,2)) for f in F)==len(E)-len(V)+1


def legal(f, V, E, first=False):
    if first: return True
    shared=[e for e in combinations(f,2) if e in E]
    return bool(shared) and set(f)&V <= {v for e in shared for v in e}


def add(f, V, E, order):
    assert legal(f,V,E,not order),(f,V,E,order)
    order.append(f); V.update(f); E.update(combinations(f,2))


def greedy(F):
    R=set(F); V=set(); E=set(); order=[]
    while R:
        f=next((f for f in sorted(R) if legal(f,V,E,not order)),None)
        if f is None: return None
        add(f,V,E,order); R.remove(f)
    return order


def relative_shell(F, P, Aorder):
    """The constructive relative theorem. Return exact facets in shell order.

    Assumes Aorder is a shelling of all root-free triangles, all non-root
    edges are in A, F is pure CM, and either root graph is forest or root
    triple is a facet. Private nonroot vertices are allowed for |P|<=2.
    """
    F=set(F); P=set(P)
    A={f for f in F if not P.intersection(f)}
    assert set(Aorder)==A and A
    V=set(); E=set(); order=[]
    for f in Aorder: add(f,V,E,order)
    AV=set(V)
    assert all(set(e)&P or e in E for e in faces(F,2))
    private={v for f in F for v in f if v not in P|AV}
    assert not private or len(P)<=2
    ears={f for f in F if private.intersection(f)}
    assert all(len(P.intersection(f))==2 for f in ears)
    core=F-ears
    R=core-A
    T={e for e in faces(core,2) if set(e)<=P}
    roots={x for f in core for x in f if x in P}
    root_triangle=next((f for f in R if set(f)<=P),None)
    cs=comps(roots,T)
    assert root_triangle or len(T)==len(roots)-len(cs)
    for C in cs:
        group={f for f in R if C.intersection(f)}
        if not group: continue
        # First horizontal introduces one root. It must exist by dual connectivity.
        first=next(f for f in sorted(group) if len(P.intersection(f))==1)
        add(first,V,E,order); R.remove(first); group.remove(first)
        # Grow the graph of root-outside incidence edges. Each horizontal
        # or vertical triangle represents an adjacency between two states.
        while group:
            if root_triangle in group and any(e in E for e in combinations(root_triangle,2)):
                # Add root triangle immediately after the first vertical,
                # before its third root can have appeared.
                f=root_triangle
            else:
                f=next((f for f in sorted(group)
                        if any(len(set(e)&P)==1 and e in E for e in combinations(f,2))),None)
                assert f is not None, (F,P,group,order)
            add(f,V,E,order); R.remove(f); group.remove(f)
    assert not R
    for f in sorted(ears): add(f,V,E,order)
    assert set(order)==F and len(order)==len(F)
    return order


def conn(G,S):
    if not S: return False
    seen={next(iter(S))}; q=list(seen)
    for v in q:
        for u in G[v]&S-seen: seen.add(u); q.append(u)
    return seen==S


def rooted_order(G,K,P,fs):
    """Complement of greedy least-neighbor growth word from connected P."""
    def key(f):
        B=K-set(f); S=set(P); seq=[]
        assert S<=B and conn(G,S)
        while S!=B:
            u=min(v for v in B-S if G[v]&S)
            seq.append(u); S.add(u)
        return tuple(seq)
    return sorted(fs,key=key)


def graph_case(G,Q,P):
    K=set(G)-set(Q); r=len(K)-3
    F={f for f in combinations(sorted(K),3)
       if conn(G,K-set(f)) and all(G[q]&(K-set(f)) for q in Q)}
    A={f for f in F if not set(f)&set(P)}
    if not A or not cm2(F): return False
    roots=set(P)&{x for f in F for x in f}
    T={e for e in faces(F,2) if set(e)<=roots}
    if len(T)!=len(roots)-len(comps(roots,T)) and tuple(sorted(P)) not in F: return False
    ao=rooted_order(G,K,set(P),A)
    relative_shell(F,P,ao)
    return True


def graph_tests():
    rng=random.Random(9217)
    counts=defaultdict(int)
    # Sample actual graph bases with a planted 4/5-cycle, avoiding triangles,
    # degree cap 4, and requiring connected deletion of the chosen edge.
    for m in (4,5):
      for n in (8,9,10,11,12,15,20):
        for _ in range(80):
            G={i:set() for i in range(n)}
            def add_edge(a,b): G[a].add(b); G[b].add(a)
            for i in range(m): add_edge(i,(i+1)%m)
            pairs=list(combinations(range(n),2)); rng.shuffle(pairs)
            for a,b in pairs:
                if b not in G[a] and len(G[a])<4 and len(G[b])<4 and not G[a]&G[b] and rng.random()<.42:
                    add_edge(a,b)
            K=set(G)-{0,1}
            if not conn(G,K): continue
            P=set(range(2,m))
            if graph_case(G,{0,1},P): counts[m]+=1
    return dict(counts)


def abstract_tests():
    rng=random.Random(2032)
    counts=defaultdict(int)
    for k in (1,2,3):
      for n in (5,6,7,8,9):
        P=set(range(k)); U=set(range(k,n))
        if len(U)<3:continue
        allf=list(combinations(range(n),3))
        for _ in range(1000):
            F={f for f in allf if rng.random()<rng.choice((.2,.35,.5,.65,.8))}
            A={f for f in F if not set(f)&P}
            if not A: continue
            ae=faces(A,2); av={v for f in A for v in f}
            if any(not set(e)&P and e not in ae for e in faces(F,2)): continue
            if k==3 and any(v not in av|P for f in F for v in f): continue
            roots={v for f in F for v in f if v in P}; T={e for e in faces(F,2) if set(e)<=roots}
            if len(T)!=len(roots)-len(comps(roots,T)) and tuple(sorted(P)) not in F:continue
            ao=greedy(A)
            if ao is None or not cm2(F):continue
            relative_shell(F,P,ao); counts[k]+=1
    return dict(counts)

if __name__=='__main__':
    print('abstract CM relative cases:',abstract_tests(),flush=True)
    print('graph common-good cases:',graph_tests(),flush=True)
