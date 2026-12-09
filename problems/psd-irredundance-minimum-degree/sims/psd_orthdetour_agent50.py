"""Exact diagnostic for Agent50 orthogonal contraction components."""
import itertools
import networkx as nx

def data(G):
    n=len(G); allmask=(1<<n)-1
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    def comps(mask):
        while mask:
            todo=mask&-mask; seen=0
            while todo:
                seen|=todo; z=todo; todo=0
                while z:
                    p=z&-z;z^=p;todo|=adj[p.bit_length()-1]&mask&~seen
            yield seen;mask^=seen
    def force(s):
        while True:
            w=allmask^s; added=0
            for c in comps(w):
                z=s
                while z:
                    p=z&-z;z^=p; k=adj[p.bit_length()-1]&c
                    if k and not (k&(k-1)):added|=k
            if not added:return s
            s|=added
    cl=[force(s) for s in range(allmask+1)]
    for s in range(allmask+1):
        out=allmask^cl[s];z=out
        while z:
            p=z&-z;z^=p
            q=(cl[s|p]^cl[s])&~p
            while q:
                b=q&-q;q^=b
                if not cl[s|b]&p:return None
    forts=[a for a in range(1,allmask+1) if cl[allmask^a]==allmask^a]
    circ=[]
    for a in sorted(forts,key=int.bit_count):
        if not any(a&b==b for b in circ):circ.append(a)
    return adj,cl,circ,forts

def bits(a):
    while a:
        z=a&-a;a^=z;yield z.bit_length()-1

def check(G):
    d=data(G)
    if d is None:return None
    adj,cl,circ,forts=d;n=len(G);allmask=(1<<n)-1
    def bm(S):return sum(1<<x for x in S)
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
    def comps(S):return [bm(C) for C in nx.connected_components(G.subgraph(list(bits(S))))]
    def qc(F):
        r=rank(F);B=[];Z=F
        for x in bits(allmask^F):
            if rank(Z|(1<<x))>rank(Z):B.append(x);Z|=1<<x
        a=nx.Graph();a.add_nodes_from(bits(allmask^F))
        for x in bits(allmask^Z):
            if rank(F|(1<<x))==r:continue
            for b in B:
                if rank((Z^(1<<b))|(1<<x))==rank(Z):a.add_edge(x,b)
        return {x:i for i,C in enumerate(nx.connected_components(a)) for x in C}
    def detour(S,u,v):
        g=G.subgraph(list(bits(S))).copy();g.remove_edge(u,v)
        return nx.has_path(g,u,v)
    cntF=cntE=cntW=cntP=cntPold=0
    for F in forts:
        if len(comps(F))!=1:continue
        cntF+=1;L=H(F);q=qc(F)
        assert rank(F)+rank(L)==rank(allmask)
        for y in bits(L):
            for x in G[y]:
                assert not (F>>x&1)
                assert q[x]==q[y],(F,x,y)
                cntE+=1
    for u,v in G.edges():
        if (adj[u]|(1<<u))==(adj[v]|(1<<v)):continue
        X=(1<<u)|(1<<v);bad=[]
        for A in forts:
            if A&X!=X:continue
            W=A^X
            if rank(A)-rank(W)!=1 or not detour(A,u,v):continue
            bad.append(A)
            if core(W)!=W:continue
            F=next(C for C in comps(W) if adj[u]&C and adj[v]&C)
            L=H(F)
            assert detour(L|X,u,v),(F,u,v)
            cntW+=1
        new=old=False
        for y in bits(adj[u]&adj[v]):
            Ly=H(1<<y)
            A=core(Ly|X)
            if A&X==X and rank(A)-rank(A^X)==1 and detour(A,u,v):old=True
            for K in comps(core(Ly)):
                if adj[u]&K and adj[v]&K:
                    q=qc(K);assert q[u]==q[v]
                    new=True
        if new:
            assert bad,(u,v,'false positive')
            cntP+=1
        if old:cntPold+=1
        if new and not old:print("NEWONLY",nx.to_graph6_bytes(G,header=False).decode().strip(),u,v)
    return cntF,cntE,cntW,cntP,cntPold

def main():
    z=[0]*5;positive=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_biconnected(G):continue
        a=check(G)
        if a is not None:
            positive+=1;z=[x+y for x,y in zip(z,a)]
    print('positive atlas',positive,'connected cyclic F / antineighbor incidences / cyclic-W witnesses / new neighborhood detections / old direct detections:',z)
    edges=[(0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),(2,3),(2,4),(2,5),(2,6),(2,8),(3,4),(3,6),(3,10),(4,5),(4,6),(4,11),(5,7),(6,9),(7,10)]
    G=nx.Graph();G.add_nodes_from(range(12));G.add_edges_from(edges)
    print('rank-seven example',check(G))
if __name__=='__main__':main()
