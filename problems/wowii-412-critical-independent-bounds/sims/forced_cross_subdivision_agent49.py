"""Exact regression for forced-cross edge 4-subdivision."""
import networkx as nx

def data(G):
    n=len(G); allmask=(1<<n)-1
    nb=[sum(1<<j for j in G[i]) for i in range(n)]
    ins=[0]*(1<<n); covers=[0]*(1<<n); ins[0]=1
    alpha=0; mis=[0]; gamma=n
    for s in range(1,1<<n):
        bit=s&-s; i=bit.bit_length()-1; t=s^bit
        ins[s]=ins[t] and not (nb[i]&t)
        covers[s]=covers[t]|nb[i]
        k=s.bit_count()
        if ins[s] and k>=alpha:
            if k>alpha: alpha=k; mis=[]
            mis.append(s)
        if covers[s]==allmask: gamma=min(gamma,k)
    C=allmask; K=0
    for s in mis: C&=s; K|=s
    W=K^C; nw=0
    for i in range(n):
        if (W>>i)&1: nw|=nb[i]
    B=allmask&~(K|nw)
    cg=[i for i in range(n) if (C>>i)&1]
    bg=[j for j in range(n) if (B>>j)&1]
    H=nx.Graph(); H.add_nodes_from(cg+bg)
    H.add_edges_from((i,j) for i in cg for j in bg if (nb[i]>>j)&1)
    nu=len(nx.max_weight_matching(H,maxcardinality=True))
    return alpha, gamma, C, K, B, B.bit_count()-nu, mis

def subdiv(G,u,v):
    n=len(G); H=G.copy(); H.remove_edge(u,v)
    nx.add_path(H,[u,n,n+1,n+2,n+3,v]); return H

def main():
    graphs=edges=0; unique=0; cases=[0,0]
    for G in nx.graph_atlas_g():
        if not len(G) or min(dict(G.degree()).values())==0: continue
        a,t,C,K,B,d,M=data(G); n=len(G); used=False
        for i,j in G.edges():
            if (C>>j)&1: i,j=j,i
            if not ((C>>i)&1) or (K>>j)&1: continue
            aa,tt,CC,KK,BB,dd,MM=data(subdiv(G,i,j))
            A=(1<<(n+1))|(1<<(n+3)); E=(1<<n)|(1<<(n+2))
            assert (aa,tt,CC,KK,BB,dd)==(a+2,t+2,C|A,K|A,B|E,d)
            assert set(MM)=={m|A for m in M}
            edges+=1; unique+=len(M)==1; cases[bool((B>>j)&1)]+=1;used=True
        graphs+=used
    print(f'{graphs} graphs; {edges} forced-cross subdivisions; {unique} unique-MIS; exterior endpoint in B0 {cases[1]}, outside B0 {cases[0]}; all exact checks passed')
if __name__=='__main__': main()
