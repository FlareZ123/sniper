import networkx as nx
from functools import lru_cache

def calc(G):
    n=len(G); edges=list(G.edges()); N=(1<<len(edges))-1
    assert set(G)==set(range(n))
    allv=(1<<n)-1
    cmasks={S:sum(1<<j for j,(u,v) in enumerate(edges) if S>>u&1 and S>>v&1) for S in range(1<<n)}
    cset={S for S in range(1<<n) if cmasks[S].bit_count()==S.bit_count()*(S.bit_count()-1)//2}
    @lru_cache(None)
    def cliques(S):
        return tuple(Q for Q in cset if Q&S==Q and not any((Q|1<<v) in cset for v in range(n) if S>>v&1 and not Q>>v&1))
    inc=[sum(1<<j for j,(a,b) in enumerate(edges) if a==v or b==v) for v in range(n)]
    @lru_cache(None)
    def extras(S,v,R):
        T={0:0}
        for C in (cmasks[C] for C in cliques(S) if C>>v&1):
            for M,c in list(T.items()):
                Q=M|C
                T[Q]=min(T.get(Q,n*n),c+1)
        return tuple((M,c) for M,c in T.items() if M&R==R)
    @lru_cache(None)
    def p(S,M):
        if not M:return 0
        ans=n*n
        for v in range(n):
            if not S>>v&1:continue
            T=S^(1<<v)
            for Q,c in extras(S,v,M&inc[v]):
                ans=min(ans,max(0,c-1)+p(T,M&~Q))
        return ans
    @lru_cache(None)
    def k(S,M):
        if not M:return 0
        ans=n*n
        for v in range(n):
            if not S>>v&1:continue
            T=S^(1<<v)
            for Q,c in extras(S,v,M&inc[v]):
                R=M&~Q
                for C in cliques(T):
                    ans=min(ans,c+k(T,R&~cmasks[C]))
        return ans
    return p(allv,N),k(allv,N)

if __name__=='__main__':
    best={}; count=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        p,k=calc(G);a=p-k+1;n=len(G);count+=1
        best[n]=max(a,best.get(n,-100))
    assert count==995
    assert best=={2:0,3:0,4:0,5:0,6:1,7:1}
    print(count,best)
