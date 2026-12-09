"""Sanity check for the girth-five core theorem. Requires networkx."""
import networkx as nx
from itertools import combinations

def adjsets(G):
    return {u:set(G.neighbors(u)) for u in G}

def is_class(H):
    A=adjsets(H)
    for u,v in combinations(A,2):
        if v not in A[u]:
            common=A[u]&A[v]
            if any(y not in A[x] for x,y in combinations(common,2)):
                return False
    for v in A:
        anti=set(A)-A[v]-{v}
        if any(y in A[x] and z in A[x] and z in A[y] for x,y,z in combinations(anti,3)):
            return False
    return True

def peel_core(H, reverse=False):
    A=adjsets(H)
    while True:
        candidates=[v for v,N in A.items() if len(N)==len(A)-1 or all(y in A[x] for x,y in combinations(N,2))]
        if not candidates:return A
        v=(max if reverse else min)(candidates)
        for u in A[v]:A[u].remove(v)
        del A[v]

def degeneracy(A):
    A={v:set(N) for v,N in A.items()}
    d=0
    while A:
        v=min(A,key=lambda v:len(A[v]))
        d=max(d,len(A[v]))
        for u in A[v]:A[u].remove(v)
        del A[v]
    return d

def has_large_component_in_G_neighbors(A,v,t):
    unseen=set(A[v])
    while unseen:
        u=unseen.pop(); stack=[u]; size=1
        while stack:
            w=stack.pop()
            new=unseen-A[w]
            unseen.difference_update(new); size+=len(new);stack.extend(new)
            if size>=t:return True
    return False

def vs_direct(H,t):
    A=adjsets(H)
    while A:
        n=len(A)
        # Universal H vertex corresponds to isolated G vertex; harmless.
        v=next((v for v in A if len(A[v])==n-1 or not has_large_component_in_G_neighbors(A,v,t)),None)
        if v is None:return False
        for u in A[v]:A[u].remove(v)
        del A[v]
    return True

def main():
    cases=thresholds=nonempty=0; sizes={}
    for H in nx.graph_atlas_g():
        if not is_class(H):continue
        cases+=1
        C=peel_core(H)
        assert C==peel_core(H,True)
        if C:
            nonempty+=1
            assert min(map(len,C.values()))>=2
            assert all(y not in C[x] for N in C.values() for x,y in combinations(N,2))
            sizes[len(C)]=sizes.get(len(C),0)+1
        d=degeneracy(C)
        for t in range(2,len(H)+2):
            thresholds+=1
            assert vs_direct(H,t)==(d<t),(H.edges(),t,d)
    assert (cases,nonempty,sizes,thresholds)==(183,20,{5:14,6:4,7:2},1129)
    for H,d in [(nx.petersen_graph(),3),(nx.hoffman_singleton_graph(),7)]:
        assert is_class(H)
        assert degeneracy(peel_core(H))==d
        assert not vs_direct(H,d) and vs_direct(H,d+1)
    print(cases,nonempty,sizes,thresholds,"Petersen and Hoffman-Singleton PASS")

if __name__=="__main__":
    main()
