#!/usr/bin/env python3
"""Independent marked/unmarked late-star certificate, requires networkx."""
import networkx as nx,random
def cert(G,order,marks):
    n=len(G);lab={v:i for i,v in enumerate(order)};X={lab[v] for v in marks};G=nx.relabel_nodes(G,lab);V=set(G)
    N={v:set(G[v])|{v} for v in V};out={v:{w for w in G[v] if w>v} for v in V};assert all(len(a)<=2 for a in out.values())
    N2={v:set().union(*(N[w] for w in N[v])) for v in V}
    E=V-set().union(*(N[v] for v in X));P=set()
    for v in range(n):
        if v in E and not N2[v]&P:P.add(v)
    A=set().union(*(out[v] for v in P));D0=P|A;U=E-set().union(*(N[v] for v in D0))
    slots={(y,x) for y in A|X for x in out[y] if x not in X};s=sum(y in X for y,x in slots);b=sum(not(len(out[x])==2 and len(out[x]&P)==1) for y,x in slots);c=sum(bool(set(C)&P) for C in nx.connected_components(G))
    assert len(U)+b<=2*len(A)+s and len(U)<=4*(len(P)-c)+s
    S=set()
    def cover(S):return U&set().union(*(N[v] for v in S))
    def pot(S):return (len(cover(S))-2*len(S),-len(S),sum(S))
    while True:
        W=cover(S);R=U-W;F=len(W)-2*len(S);pri={v:W-cover(S-{v}) for v in S}
        add=next((v for v in V-S if len(N[v]&R)>=3),None)
        rem=next((v for v in S if len(pri[v])<=2),None)
        sw=next(((v,x) for v in S if len(pri[v])==3 for x in pri[v] if x>v and len(out[x]&R)==2),None)
        if add is not None:T=S|{add}
        elif rem is not None:T=S-{rem}
        elif sw is not None:T=S-{sw[0]}|{sw[1]}
        else:break
        assert pot(T)>pot(S);S=T
    assert F>=len(S) and all(len(N[v]&R)<=2 for v in V)
    H=nx.Graph();H.add_nodes_from(R);H.add_edges_from((q,z) for q in R for z in N2[q]&R if q<z)
    delete=set();bad={};k=0
    for a,z in H.edges:
        a,z=sorted((a,z))
        if z in G[a] or any(x>a for x in N[a]&N[z]):continue
        x=min(N[a]&N[z]);assert x not in R and x<a and out[x]=={a,z};assert x not in bad;bad[x]=(a,z)
        if x not in U:assert any(y<x for y in N[x]&(A|X));k+=1
        else:
            C=N[x]&S;assert C and all(v<x for v in C)
            if len(C)==1:assert len(pri[next(iter(C))])>=4
        delete.add(a)
    assert k<=b
    internal=sum(x in U for x in bad)
    assert len(W)+internal<=3*F
    assert len(delete)<=b+internal
    color={}
    for v in sorted(R-delete,reverse=True):color[v]=next(i for i in range(3) if not any(color.get(w)==i for w in H[v]))
    C=max(({v for v,j in color.items() if j==i} for i in range(3)),key=len)
    assert 3*len(C)>=len(U)-b-3*F
    match=nx.maximal_matching(H);Q=R-{v for e in match for v in e};D=D0|S|Q|{min(N[a]&N[z]) for a,z in match};K=max((P,Q,C),key=len)
    assert all(not (N2[v]-{v})&K for v in K) and K<=E
    assert V==set().union(*(N[v] for v in D|X))
    assert 6*len(D)<=33*len(K)-12*c+3*s-max(0,len(K)-8*c+s)
    assert 3*len(D)<=16*len(K)-2*c+s
    return len(D),len(K)
def run():
    rng=random.Random(51);count=0
    for G in nx.graph_atlas_g():
        if not len(G):continue
        H=G.copy();order=[]
        while H:
            cand=[v for v,d in H.degree if d<=2]
            if not cand:break
            v=rng.choice(cand);order.append(v);H.remove_node(v)
        if len(order)!=len(G):continue
        cert(G,order,());cert(G,order,[v for v in G if rng.random()<.25]);count+=2
    for _ in range(2000):
        n=rng.randrange(1,151);G=nx.empty_graph(n)
        for v in range(n):G.add_edges_from((v,w) for w in rng.sample(range(v+1,n),min(n-v-1,rng.choice([0,1,2,2,2,2]))))
        cert(G,list(range(n)),());cert(G,list(range(n)),[v for v in G if rng.random()<.2]);count+=2
    print('PASS',count,'marked/unmarked instances')
if __name__=='__main__':run()
