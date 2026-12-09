"""Exact graph-only contraction component and one-coloop recovery checks."""
from psd_orthdetour_agent50 import data
import networkx as nx

def bits(a):
    while a:
        z=a&-a;a^=z;yield z.bit_length()-1

def check(G):
    out=data(G)
    if not out:return None
    adj,cl,circ,forts=out;n=len(G);allmask=(1<<n)-1
    def rank(S):
        B=0
        for x in bits(S):
            T=B|(1<<x)
            if not any(T&c==c for c in circ):B=T
        return B.bit_count()
    def H(S):
        A=S
        for i in bits(S):A|=adj[i]
        return allmask^A
    def core(S):return allmask^cl[allmask^S]
    def comps(S):return list(nx.connected_components(G.subgraph(list(bits(S)))))
    def qdata(F):
        L=H(F);B=[];Z=F
        for x in list(bits(L))+list(bits((allmask^F)&~L)):
            if rank(Z|(1<<x))>rank(Z):B.append(x);Z|=1<<x
        a=nx.Graph();a.add_nodes_from(bits(allmask^F))
        for x in bits(allmask^Z):
            if rank(F|(1<<x))==rank(F):continue
            for b in B:
                if rank((Z^(1<<b))|(1<<x))==rank(Z):a.add_edge(x,b)
        return list(nx.connected_components(a)),set(x for x in B if not (L>>x&1))
    d=rank(allmask);z=[0]*7
    for F in forts:
        L=H(F);delta=d-rank(F)-rank(L);assert delta>=0
        z[0]+=1;z[1]+=delta>0
        qs,E=qdata(F);assert len(E)==delta
        Q={x:i for i,C in enumerate(qs) for x in C}
        g=nx.Graph();g.add_nodes_from(bits(allmask^F));g.add_edges_from((x,y) for x,y in G.edges() if not (F>>x&1 or F>>y&1) and (L>>x&1 or L>>y&1))
        gs=list(nx.connected_components(g))
        for C in gs:assert len({Q[x] for x in C})==1
        for C in qs:
            if not (C&E):assert C in gs,(F,C,E)
        if delta==0:
            assert {frozenset(C) for C in gs}=={frozenset(C) for C in qs}
            z[2]+=1
        z[3]+=sum(C not in gs for C in qs)
        for u,v in G.edges():
            if F>>u&1 or F>>v&1 or not (adj[u]&F and adj[v]&F):continue
            if not nx.has_path(g,u,v):continue
            if not any(any(G.has_edge(u,x) for x in C) and any(G.has_edge(v,x) for x in C) for C in comps(F)):continue
            X=(1<<u)|(1<<v)
            assert any(A&F==F and A&X==X and rank(A)-rank(A^X)==1 for A in forts),(F,u,v)
            z[4]+=1
            P=nx.shortest_path(g,u,v);S=sum(1<<x for x in P if L>>x&1)
            assert rank(S)==S.bit_count() and S.bit_count()<=rank(L)
            assert F&H(S)==F
            z[5]+=1
    for F in range(1,allmask+1):
        if len(comps(F))!=1 or any(rank(F|1<<x)==rank(F) for x in bits(allmask^F)):continue
        K=core(F);P=F^K
        if not K or P.bit_count()!=1:continue
        assert rank(K)+rank(H(K))==d
        assert H(H(K))==K
        assert rank(H(K))-rank(H(F))==1+d-rank(F)-rank(H(F))
        z[6]+=1
    return z

def main():
    z=[0]*7;n=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_biconnected(G):continue
        a=check(G)
        if a is not None:
            n+=1;z=[x+y for x,y in zip(z,a)]
    print('atlas',n,z)
    for g6 in [b'H`^PHyG',b'J@~OHz?Ge@?']:
        print(g6,check(nx.from_graph6_bytes(g6)))
if __name__=='__main__':main()
