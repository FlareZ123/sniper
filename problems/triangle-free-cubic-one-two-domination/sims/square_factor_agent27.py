import networkx as nx
import random

def construct(G, squares):
    n=len(G)
    groups=[]; mate={}; group={}; ext={}
    for a,b,c,d in squares:
        i=len(groups);groups += [(a,c),(b,d)];mate[i]=i+1;mate[i+1]=i
        for v in (a,c):group[v]=i
        for v in (b,d):group[v]=i+1
        for v in (a,b,c,d):
            nbr=set(G[v])-set((a,b,c,d));assert len(nbr)==1;ext[v]=nbr.pop()
    J=nx.MultiGraph();J.add_nodes_from(range(len(groups)))
    for v,w in ext.items():
        if v<w:J.add_edge(group[v],group[w],ports=(v,w))
    assert all(d==2 for _,d in J.degree())
    comps=list(nx.connected_components(J));cid={v:i for i,C in enumerate(comps) for v in C}
    odd={i for i,C in enumerate(comps) if len(C)%2};tri={i for i,C in enumerate(comps) if len(C)==3}
    H=nx.Graph();H.add_nodes_from(odd)
    for i in mate:
        a,b=cid[i],cid[mate[i]]
        if a in tri:assert a!=b
        if a in odd and b in odd and (a in tri or b in tri):H.add_edge(a,b,groups=(i,mate[i]))
    M=nx.max_weight_matching(H,maxcardinality=True)
    donors={};receivers={}
    for a,b in M:
        if a not in tri:a,b=b,a
        p,q=H[a][b]['groups']
        if cid[p]!=a:p,q=q,p
        donors[a]=p;receivers[b]=q
    chosen=set()
    for i,C in enumerate(comps):
        if i in donors:
            p=donors[i];a,b=sorted(set(C)-{p})
            for v,w in ext.items():
                if group[v]==p and group[w]==a:chosen.update((v,w))
                if group[v]==b and group[w]==p:chosen.add(v)
        else:
            F=nx.Graph(J.subgraph(C))
            if i in receivers:F.remove_node(receivers[i])
            m=nx.max_weight_matching(F,maxcardinality=True)
            assert len(m)==len(C)//2
            for u,v in m:
                ports=next(iter(J[u][v].values()))['ports'];chosen.update(ports)
    assert len(chosen)==sum(2*(len(C)//2) for C in comps)+len(M)
    assert 5*len(chosen)>=2*n
    assert all(sum(w in chosen for w in G[v])<=1+(v in chosen) for v in G)
    return len(chosen),len(tri),len(M)

def random_case(k,rng):
    n=4*k;G=nx.Graph();squares=[tuple(range(4*i,4*i+4)) for i in range(k)]
    for a,b,c,d in squares:G.add_edges_from(((a,b),(b,c),(c,d),(d,a)))
    while True:
        p=list(range(n));rng.shuffle(p);edges=list(zip(p[::2],p[1::2]))
        if all(a//4!=b//4 for a,b in edges):break
    G.add_edges_from(edges)
    return G,squares

if __name__=='__main__':
    rng=random.Random(27);hist={};count=0
    for k in range(2,31):
        for _ in range(100):
            G,S=random_case(k,rng)
            t,q,m=construct(G,S);count+=1
            hist[k]=min(hist.get(k,4*k),t)
    print('validated',count,'random square-factor instances; minimum constructed T by square count',hist)
