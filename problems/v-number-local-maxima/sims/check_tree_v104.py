"""Independent exact census for tree stabilization and full-support block additivity."""
from functools import lru_cache
import networkx as nx


def compositions(n, k):
    if k == 1:
        yield (n,); return
    for a in range(n+1):
        for q in compositions(n-a,k-1):
            yield (a,)+q


def matching_solver(G):
    vertices = tuple(G.nodes)
    ind = {v:i for i,v in enumerate(vertices)}
    adj = tuple(tuple(sorted({ind[u] for u in G[v]} | {ind[v]})) for v in vertices)
    @lru_cache(None)
    def nu(e):
        if not any(e): return 0
        i=next(i for i,c in enumerate(e) if c)
        q=list(e); q[i]-=1
        best=nu(tuple(q))
        for j in adj[i]:
            if q[j]:
                q[j]-=1
                best=max(best,1+nu(tuple(q)))
                q[j]+=1
        return best
    def exposed(e,t):
        E=set()
        for i,c in enumerate(e):
            if c:
                q=list(e);q[i]-=1
                if nu(tuple(q))==t:E.add(i)
        return E
    return vertices,adj,nu,exposed


def tree_formula(G):
    if len(G)<=2:return 1
    H=[v for v in G if G.degree(v)>=2]
    P={v for v in H if any(G.degree(u)==1 for u in G[v])}
    U=set(H)-P
    return len(P)+len(nx.max_weight_matching(G.subgraph(U),maxcardinality=True))


def brute_tree_stab(G):
    vertices,adj,nu,exposed=matching_solver(G)
    n=len(vertices)
    for t in range(n):
        for e in compositions(2*t+1,n):
            if nu(e)!=t:continue
            E=exposed(e,t)
            if all(E.intersection(N) for N in adj):
                # Check direct socle condition without using domination lemma.
                for i in range(n):
                    q=list(e);q[i]+=1
                    assert nu(tuple(q))==t+1
                return t+1,e
    raise AssertionError('no witness')


def full_support_budget(G):
    if len(G)==1:return 0
    _,_,nu,exposed=matching_solver(G);n=len(G)
    for t in range(n//2,n):
        for q in compositions(2*t+1-n,n):
            e=tuple(x+1 for x in q)
            if nu(e)==t and len(exposed(e,t))==n:return t
    raise AssertionError('no factor-critical blowup')


def run():
    num=0
    for n in range(1,9):
        gs=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        cases=0
        for G in gs:
            predicted=tree_formula(G)
            actual,e=brute_tree_stab(G)
            assert actual==predicted,(G.edges,actual,predicted,e)
            if n>=2:assert actual<=n//2
            cases+=1;num+=1
        print('tree order',n,'cases',cases,flush=True)
    print('tree census total',num,flush=True)
    num=0
    maxima={}
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):continue
        actual,_=brute_tree_stab(G)
        assert actual<=max(1,len(G)//2),(G.edges,actual)
        maxima[len(G)]=max(maxima.get(len(G),0),actual)
        t=full_support_budget(G)
        rhs=sum(full_support_budget(G.subgraph(B)) for B in nx.biconnected_components(G))
        assert t==rhs,(G.edges,t,rhs)
        num+=1
    assert maxima=={n:max(1,n//2) for n in range(1,8)}
    print('block-additivity and sharp-bound census',num,'connected graphs of order at most 7',flush=True)
    print('maxima by order',maxima,flush=True)


if __name__=='__main__':run()
