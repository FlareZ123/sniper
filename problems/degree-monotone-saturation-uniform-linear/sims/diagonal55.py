"""Finite diagonal tests; NetworkX 3.6.1, Python standard library.
No general classification is inferred.
"""
import networkx as nx
from itertools import combinations
from functools import lru_cache

def trace(A):
    n=len(A); full=(1<<n)-1
    deg=[x.bit_count() for x in A]; forward=[sum(1<<j for j in range(n) if deg[j]>=deg[i])&A[i] for i in range(n)]
    low=min(deg); high=max(deg)
    @lru_cache(None)
    def dfs(mask,i):
        if mask==full:return True
        available=forward[i]&~mask
        # Must use remaining minimal degree first.
        mind=min(deg[j] for j in range(n) if not mask>>j&1)
        while available:
            bit=available&-available;available-=bit;j=bit.bit_length()-1
            if deg[j]!=mind:continue
            if dfs(mask|bit,j):return True
        return False
    return any(dfs(1<<i,i) for i in range(n) if deg[i]==low)

def check(A):
    if trace(A):return False
    for i,j in combinations(range(len(A)),2):
        if A[i]>>j&1:continue
        A[i]^=1<<j;A[j]^=1<<i
        ok=trace(A)
        A[i]^=1<<j;A[j]^=1<<i
        if not ok:return False
    return True

def thomassen():
    g=nx.petersen_graph();ne=sorted(g[0]);g.remove_node(0)
    H=nx.Graph()
    for i in range(4):
        H.add_edges_from(((i,x),(i,y)) for x,y in g.edges())
    for i,j in [(0,1),(2,3)]:
        H=nx.contracted_nodes(H,(i,ne[0]),(j,ne[0]),self_loops=False)
    for i,j in [(0,2),(1,3)]:
        H.add_edge((i,ne[1]),(j,ne[1]));H.add_edge((i,ne[2]),(j,ne[2]))
    return nx.convert_node_labels_to_integers(H)

def endpoints(g):
    n=len(g);A=[sum(1<<j for j in g[i]) for i in range(n)];N=(1<<n)-1
    # A DFS starting from a proposed endpoint; memoization for subsets.
    @lru_cache(maxsize=500000)
    def path(S,i):
        S ^= 1<<i
        if not S:return True
        moves=A[i]&S
        if not moves:return False
        # All remaining vertices must lie in one connected component and
        # at most one vertex may have degree <= 1 in the remaining graph
        # plus current endpoint.
        possible=S|(1<<i)
        z=S;ends=0
        while z:
            b=z&-z;z-=b;j=b.bit_length()-1
            deg=(A[j]&possible).bit_count()
            if deg==0:return False
            if deg==1:
                ends+=1
                if ends>1:return False
        while moves:
            b=moves&-moves;moves-=b
            if path(S,b.bit_length()-1):return True
        return False
    ans=[]
    for v in range(n):
        mask=N^(1<<v)
        E=sum(1<<u for u in range(n) if u!=v and not (A[v]>>u&1) and path(mask,u))
        ans.append(E)
        # Each possible deleted vertex is tested.
    bad=[(u,v) for u,v in combinations(range(n),2) if not(A[u]>>v&1) and not(ans[v]>>u&1) and not(ans[u]>>v&1)]
    print('Thomassen order',n,'edges',g.number_of_edges(),'uncovered nonedges',len(bad),'total nonedges',n*(n-1)//2-g.number_of_edges())
    return ans,bad


def ordinary_trace(g):
    n=len(g)
    if n==0:return True
    I={v:i for i,v in enumerate(g)}
    A=[sum(1<<I[v] for v in g[u]) for u in g]
    @lru_cache(None)
    def path(S,i):
        if S==1<<i:return True
        z=A[i]&(S^(1<<i))
        while z:
            b=z&-z;z-=b
            if path(S^(1<<i),b.bit_length()-1):return True
        return False
    return any(path((1<<n)-1,i) for i in range(n))

def atlas():
    ans={}; counts={}; all_bad=True
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2:continue
        A=[sum(1<<v for v in g[i]) for i in range(n)]
        if not check(A):continue
        counts[n]=counts.get(n,0)+1
        ans[n]=min(ans.get(n,10**9),g.number_of_edges())
        deg=dict(g.degree())
        groups={d:[u for u in g if deg[u]==d] for d in set(deg.values())}
        all_bad &= any(not ordinary_trace(g.subgraph(vs)) for vs in groups.values())
    print('atlas minima',sorted(ans.items()),'saturated counts',sorted(counts.items()))
    print('each saturated graph has a nontraceable degree class:',all_bad)
    assert sorted(ans.items())==[(2,0),(3,2),(4,5),(5,9),(6,14),(7,12)]
    assert all_bad

if __name__=='__main__':
    atlas()
    H=thomassen()
    assert len(H)==34 and H.number_of_edges()==52
    E,bad=endpoints(H)
    assert len(bad)==181
