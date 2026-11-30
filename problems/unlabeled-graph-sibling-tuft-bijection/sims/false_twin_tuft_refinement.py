#!/usr/bin/env python3
"""Generalized signed-orbit bijection, conditional on the sibling statistic.

Run alongside sibling_tuft_signed_bijection.py, with NetworkX only for --atlas.
Preserves order, sibling number, pruning core and homomorphic equivalence;
exchanges corrected max false-twin statistic (star exception) with tuft.
"""
from collections import defaultdict, Counter
from functools import lru_cache
import argparse
import sibling_tuft_signed_bijection as st


def star(A):
    return len(A)>=2 and sorted(x.bit_count() for x in A)==[1]*(len(A)-1)+[len(A)-1]


def false(A):
    return max(map(len,st.false_twin_classes(A)))-1


def fstar(A):
    return len(A)-1 if star(A) else false(A)


@lru_cache(None)
def prune(A):
    if len(A)==1:return A
    deletable={v for v in range(len(A)) if A[v].bit_count()==1}
    for C in st.true_twin_classes(A)+st.false_twin_classes(A):
        if len(C)>=2:deletable.update(C)
    if not deletable:return A
    v=min(deletable)
    return prune(st.bare(st.induced(A,[u for u in range(len(A)) if u!=v])))


@lru_cache(None)
def all_pruned(A):
    """Independent exhaustive deletion-order verifier."""
    if len(A)==1:return frozenset((A,))
    d={v for v in range(len(A)) if A[v].bit_count()==1}
    for C in st.true_twin_classes(A)+st.false_twin_classes(A):
        if len(C)>=2:d.update(C)
    if not d:return frozenset((A,))
    return frozenset(c for v in d for c in all_pruned(st.bare(st.induced(A,[u for u in range(len(A)) if u!=v]))))


@lru_cache(None)
def features(A,S,R,side):
    F=[(1,sum(1<<v for v in C)) for C in st.true_twin_classes(A) if len(C)>=S+2]
    if side==0:
        F += [(2,sum(1<<v for v in C)) for C in st.false_twin_classes(A) if len(C)>=R+2]
    else:
        F += [(2,1<<v) for v in range(len(A)) if sum(A[u].bit_count()==1 for u in st.bits(A[v]))>=R+1]
    return tuple(sorted(F))


def from_features(A,F,M,S,R,side):
    typ=[0]*len(A); removed=set()
    for i in st.bits(M):
        k,m=F[i];L=list(st.bits(m));v=L[0]
        if k==1:
            W=L[1:S+2];assert len(W)==S+1
        elif side==0:
            W=L[1:R+2];assert len(W)==R+1
        else:
            W=[u for u in st.bits(A[v]) if A[u].bit_count()==1][:R+1]
            assert len(W)==R+1
        assert typ[v]==0 and v not in removed
        assert all(w not in removed and typ[w]==0 for w in W)
        typ[v]=k;removed.update(W)
    keep=[v for v in range(len(A)) if v not in removed]
    z=st.canon_v(st.induced(A,keep),[typ[v] for v in keep])
    assert not (len(z[0])==1 and z[1]==(2,))
    return z


def to_features(z,S,R,side):
    D,typ=z
    n=0;roots=[];pendant=[];marks=[]
    for k in typ:
        if k==0:
            roots.append([n]);n+=1
        elif k==1 or side==0:
            m=S+2 if k==1 else R+2
            roots.append(list(range(n,n+m)));marks.append((k,n,n+1));n+=m
        else:
            roots.append([n]);marks.append((k,n,n+1))
            pendant.extend((n,w) for w in range(n+1,n+R+2));n+=R+2
    A=[0]*n
    def edge(v,w):A[v]|=1<<w;A[w]|=1<<v
    for v,k in enumerate(typ):
        if k==1:
            for i,x in enumerate(roots[v]):
                for y in roots[v][:i]:edge(x,y)
        for w in st.bits(D[v]):
            if w<v:
                for x in roots[v]:
                    for y in roots[w]:edge(x,y)
    for v,w in pendant:edge(v,w)
    C,_,order=st.canonical(tuple(A),((),)*len(A));p=st.inverse(order)
    F=features(C,S,R,side);M=0
    for k,v,w in marks:
        v,w=p[v],p[w]
        if k==2 and side==1:j=F.index((k,1<<v))
        else:j=next(i for i,(l,m) in enumerate(F) if l==k and m&(1<<v) and m&(1<<w))
        assert not M&(1<<j)
        M|=1<<j
    return C,F,M


@lru_cache(None)
def cancel(z,S,R,side):
    G,F,M=to_features(z,S,R,side)
    assert not (len(G)==R+2 and star(G)) # all-U exceptional star removed; no other admissible variant
    if not F:
        assert not M
        return z
    idx={f:i for i,f in enumerate(F)}
    H=tuple(sorted(set(tuple(idx[(k,st.map_mask(m,p))] for k,m in F)
                       for p in st.automorphisms(G,((),)*len(G)))))
    rep,pairs=st.cancel_action(H,(1<<len(F))-1,0)
    assert rep[M] in pairs
    z2=from_features(G,F,pairs[rep[M]],S,R,side)
    assert sum(k!=0 for k in z[1])%2 != sum(k!=0 for k in z2[1])%2
    return z2


def params(G,side):
    return st.stats(G)[0],fstar(G) if side==0 else st.stats(G)[1]


def exact_sign(z):
    i,j,v=z
    return (-1)**(i+j+sum(k!=0 for k in v[1]))


@lru_cache(None)
def cancel_exact(z,S,R,side):
    i,j,v=z
    w=cancel(v,S-i,R-j,side)
    if w!=v:return i,j,w
    G,F,M=to_features(v,S-i,R-j,side);assert not M and not F
    p,q=params(G,side)
    assert p<=S-i and q<=R-j
    if p<S:return 1-i,j,v
    if q<R:return i,1-j,v
    assert i==j==0
    return z


def refined_bijection(A,side):
    """side=0 uses (s,corrected f); side=1 uses (s,t)."""
    A=st.bare(A)
    if len(A)<=2 or star(A):return A,0
    S,R=params(A,side)
    z=(0,0,st.canon_v(A,[0]*len(A)));seen={z};steps=0
    assert cancel_exact(z,S,R,side)==z
    while True:
        q=cancel_exact(z,S,R,1-side)
        if q==z:
            i,j,v=z;assert i==j==0
            G,F,M=to_features(v,S,R,1-side)
            assert not F and not M and params(G,1-side)==(S,R)
            return G,steps
        assert q not in seen and exact_sign(q)==-1;seen.add(q)
        r=cancel_exact(q,S,R,side)
        assert r!=q and r not in seen and exact_sign(r)==1
        seen.add(r);z=r;steps+=2


@lru_cache(None)
def has_hom(A,B):
    """Exact graph homomorphism by degree-ordered backtracking."""
    order=sorted(range(len(A)),key=lambda v:-A[v].bit_count());assignment={}
    def dfs(k):
        if k==len(order):return True
        v=order[k];poss=(1<<len(B))-1
        for w,b in assignment.items():
            if A[v]&(1<<w):poss&=B[b]
        for b in st.bits(poss):
            assignment[v]=b
            if dfs(k+1):return True
            del assignment[v]
        return False
    return dfs(0)


def atlas_test(maxn):
    import networkx as nx
    groups=defaultdict(list)
    for g in nx.graph_atlas_g():
        if 1<=len(g)<=maxn and nx.is_connected(g):
            A=st.bare(tuple(sum(1<<w for w in g[v]) for v in range(len(g))))
            groups[len(g)].append(A)
    for n,graphs in sorted(groups.items()):
        allg=set(graphs);result=set();total=longest=0;pruned=set()
        for A in graphs:
            G,steps=refined_bijection(A,0)
            assert G in allg and G not in result and refined_bijection(G,1)[0]==A
            assert params(A,0)==params(G,1)
            assert prune(A)==prune(G) and all_pruned(A)==frozenset((prune(A),))
            assert has_hom(A,G) and has_hom(G,A)
            result.add(G);pruned.add(prune(A));total+=steps;longest=max(longest,steps)
        assert result==allg
        print(f'n={n} graphs={len(graphs)} pruning cores={len(pruned)} all maps/inverses/statistics/cores/homomorphisms PASS; edges total={total}, maximum={longest}',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--atlas',type=int,default=7)
    atlas_test(p.parse_args().atlas)
