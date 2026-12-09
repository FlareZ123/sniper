"""Exact closure subset DP and ZIr invariants; atlas cone checks need networkx."""
def invariants(G):
    n=len(G)
    V=(1<<n)-1
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    cl=[0]*(V+1)
    for B in range(V,-1,-1):
        W=B
        cl[B]=B
        while W:
            bit=W&-W
            W-=bit
            T=N[bit.bit_length()-1] & (V^B)
            if T and T&(T-1)==0:
                cl[B]=cl[B|T]
                break
    ir=[True]*(V+1)
    ZIR=0
    for S in range(V+1):
        W=S
        while W:
            bit=W&-W
            W-=bit
            if cl[S^bit]&bit:
                ir[S]=False
                break
        if ir[S]:
            ZIR=max(ZIR,S.bit_count())
    zir=n+1
    for S in range(V+1):
        if not ir[S]:
            continue
        W=V^S
        while W:
            bit=W&-W
            W-=bit
            if ir[S|bit]:
                break
        else:
            zir=min(zir,S.bit_count())
    return zir,ZIR


if __name__=='__main__':
    import networkx as nx
    from itertools import combinations
    count=upper=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if not n or any(d==0 for _,d in G.degree()):
            continue
        gamma=next(k for k in range(n+1)
                   if any(all(v in S or set(G[v])&S for v in G)
                          for C in combinations(G,k) for S in [set(C)]))
        J=G.copy()
        J.add_edges_from((n,i) for i in G)
        _,z=invariants(J)
        assert n-gamma<=z<=n-gamma+1
        count+=1
        upper+=z==n-gamma+1
    print('PASS',count,'isolate-free atlas cones; upper offset one',upper)
