"""Finite diagnostics for the smaller universal-core closure criterion."""
from random import Random
from itertools import combinations
import networkx as nx
from seed_closure_agent51 import data, expand, seed, dual


def threshold(n,d,e):
    K=n-2*d-2
    return min(K,max((K+d+int(e is not None)+2)//2,2*K-2*d+1))


def check(G,U,params,make_seeds):
    d,delta,D,e,S,safe=params; H=G.copy(); n=len(G)
    if make_seeds:
        for u in U: seed(H,G,u,D,e)
    else:
        H.add_edges_from((u,v) for u in U for v in H if u!=v)
    k=len(U); assert all(H.degree(u)==n-1 for u in U)
    num=0
    for u,v in combinations([u for u in H if u!=e and u not in U],2):
        if D[u][v]>=3 and D[u][v]%2 and not H.has_edge(u,v):
            T=set(H)-{u,v}-set(H[u])-set(H[v]);t=len(T)
            if t>=k:
                Kuv=n-2-G.degree(u)-G.degree(v)
                assert k>2*(t-d) and d+k>Kuv and 2*k>=t+d+int(e is not None)+1
            dual(H,u,v);num+=1
    if e is not None: H.remove_node(e)
    assert 2*min(dict(H.degree()).values())>=len(H)
    return num


if __name__=='__main__':
    r=Random(511894);C=nx.cycle_graph(7);total=0;count=0
    for m in range(5,16):
        G=expand(C,[m,m,(3*m-1)//2,2*m-1,2*m-1,(3*m)//2,m])
        p=data(G);assert p is not None
        d,delta,D,e,S,safe=p;k=threshold(len(G),d,e)
        assert k<len(G)-2*d-2 and len(S)>=k and e is None
        total+=check(G,r.sample(sorted(S),k),p,True);count+=1
        for _ in range(3):
            total+=check(G,r.sample(list(G),k),p,False);count+=1
    print(f'{count} smaller-core schedules; {total} actual post-core odd-edge additions PASS')
