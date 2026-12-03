"""Literal exchange checks and constructive proper bridge-fort certificates."""
from collections import Counter
from itertools import combinations
import random
import networkx as nx
from psd_line_multipartite_agent10 import Literal


def positive(H):
    n=len(H)
    if all(d==2 for _,d in H.degree()): return True
    if n<=6 and H.number_of_edges()==n*(n-1)//2:return True
    models=[nx.complete_multipartite_graph(2,1,1), nx.complete_multipartite_graph(2,3),nx.complete_multipartite_graph(2,2,1),nx.complete_multipartite_graph(3,3),nx.circular_ladder_graph(3)]
    d=nx.complete_multipartite_graph(2,3); d.add_edge(2,3); models.append(d)
    return any(nx.is_isomorphic(H,J) for J in models)


def extend(G,T):
    T=T.copy()
    while set(T)!=set(G):
        u,v=next((u,v) for u in T for v in G[u] if v not in T)
        T.add_edge(u,v)
    return T


def proper_cycle_at_edge(H,x,y):
    J=H.copy();J.remove_edge(x,y);p=nx.shortest_path(J,x,y)
    assert len(p)<len(H)
    return nx.Graph(zip(p,p[1:]))


def side_path(H,u,v,A):
    J=H.subgraph(set(A)|{u,v}).copy()
    if J.has_edge(u,v):J.remove_edge(u,v)
    return nx.shortest_path(J,u,v)


def cycle_side(H,u,v,As):
    paths=[side_path(H,u,v,A) for A in As]
    if len(As)==1:paths.append([u,v])
    T=nx.Graph(e for p in paths for e in zip(p,p[1:]))
    X={u,v}|set().union(*map(set,As))
    if set(T)!=X:return extend(H.subgraph(X),T)
    p=next(p for p in paths if len(p)>=4)
    T.remove_edge(p[1],p[2]);return T


def both_side(H,u,v,A):
    """Both u and v have at least two neighbors in connected side A."""
    U=set(H[u])&set(A);V=set(H[v])&set(A)
    assert len(U)>=2 and len(V)>=2 and not H.has_edge(u,v)
    for X in combinations(U,2):
        for Y in combinations(V,2):
            if set(X)!=set(Y):
                T=nx.Graph([(u,x) for x in X]+[(v,y) for y in Y]);assert nx.is_forest(T)
                G=H.subgraph(set(A)|{u,v})
                T.add_nodes_from(G)
                for x,y in G.edges():
                    if not nx.has_path(T,x,y):T.add_edge(x,y)
                assert nx.is_tree(T);return T
    assert U==V and len(U)==2
    if len(A)==2:return None
    T=nx.Graph([(u,x) for x in U]+[(v,x) for x in U]);return extend(H.subgraph(set(A)|{u,v}),T)


def pair_witness(H):
    for x,v in nx.non_edges(H):
        J=H.copy();J.remove_nodes_from([x,v]);
        if not nx.is_connected(J):continue
        bad=[z for z in set(H[x])&set(H[v]) if H.degree(z)==3]
        if len(bad)>1:continue
        a=bad[0] if bad else next(iter(H[x]));J.add_edge(x,a);return J
    return None


def witness(H):
    n=len(H);delta=min(dict(H.degree()).values())
    if positive(H):return None
    for x,y in H.edges():
        if H.degree(x)==H.degree(y)==2:return proper_cycle_at_edge(H,x,y)
    if delta>=3:
        T=pair_witness(H)
        if T is not None:return T
        if H.number_of_edges()==n*(n-1)//2:
            a,b,c,d,e,f=list(H)[:6]; return nx.Graph([(a,b),(b,c),(c,a),(d,e),(e,f),(f,d),(a,d)])
    for u,v in combinations(H,2):
        As=list(nx.connected_components(H.subgraph(set(H)-{u,v})))
        if len(As)<2:continue
        big=[A for A in As if len(A)>=2]
        if H.has_edge(u,v):
            if big:return cycle_side(H,u,v,[big[0]])
            if len(As)>=3:
                x,y=[next(iter(A)) for A in As[:2]]; return nx.Graph([(x,u),(u,v),(v,y)])
        elif len(As)>=3:
            if big:
                A=big[0];B=next(B for B in As if B!=A);return cycle_side(H,u,v,[A,B])
            if len(As)>=4:
                x,y,z=[next(iter(A)) for A in As[:3]];return nx.Graph([(x,u),(u,z),(z,v),(v,y)])
        else:
            for A in As:
                if len(set(H[u])&A)>=2 and len(set(H[v])&A)>=2:
                    T=both_side(H,u,v,A)
                    if T is not None:return T
    raise AssertionError(('unclassified',nx.to_graph6_bytes(H,header=False)))


def st_order(H,s,t):
    J=H.copy();J.remove_edge(s,t);order=nx.shortest_path(J,s,t)
    while len(order)<len(H):
        S=set(order);C=next(iter(nx.connected_components(H.subgraph(set(H)-S))));attach=[u for u in S if set(H[u])&C];assert len(attach)>=2
        a,b=sorted(attach[:2],key=order.index);J=H.subgraph(C|{a,b}).copy()
        if J.has_edge(a,b):J.remove_edge(a,b)
        p=nx.shortest_path(J,a,b);i=order.index(a)+1;order[i:i]=p[1:-1]
    return order


def check(H,counts,exhaustive=False):
    L=Literal(H);pred=positive(H)
    if exhaustive:
        assert L.exchange()==pred,(nx.to_graph6_bytes(H,header=False),pred);counts['literal_exchange']+=1
    if pred:counts['positive']+=1
    else:
        T=witness(H);assert T is not None and nx.is_connected(T) and len(T)<len(H) and list(nx.bridges(T))
        assert L.fort(L.mask(T.edges()));counts['proper_bridge_fort']+=1
    t=next(iter(H));s=next(iter(H[t]));order=st_order(H,s,t);rank={x:i for i,x in enumerate(order)}
    es=[(x,next(y for y in H[x] if rank[y]<rank[x])) for x in order[1:-1]]
    assert len(es)==len(H)-2 and L.free(L.mask(es));counts['st_forest']+=1


def main():
    C=Counter()
    for H in nx.graph_atlas_g():
        if len(H)>=3 and nx.is_biconnected(H):check(H,C,len(H)<=6)
    R=random.Random(314159)
    for n in range(8,41):
        for j in range(30):
            H=nx.cycle_graph(n); non=list(nx.non_edges(H));R.shuffle(non);H.add_edges_from(non[:R.randint(1,len(non))]);check(H,C)
    print(dict(C))
if __name__=='__main__':main()
