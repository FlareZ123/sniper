"""Independent exact tests for WOWII 232 and the girth refinement.
NetworkX >=3.  No SAT solver and no randomized tests needed.
"""
from itertools import combinations
from collections import Counter
import networkx as nx


def total(G,D):
    return all(set(G[v]) & D for v in G)


def gamma(G):
    V=list(G); idx={v:i for i,v in enumerate(V)}
    masks=[sum(1<<idx[w] for w in G[v]) for v in V]
    for k in range(2,len(V)+1):
        for D in combinations(range(len(V)),k):
            b=sum(1<<i for i in D)
            if all(x&b for x in masks): return k
    raise AssertionError('no TDS')


def gamma_tree(G):
    root=next(iter(G)); parent={root:None}; order=[root]
    for v in order:
        for w in G[v]:
            if w!=parent[v]: parent[w]=v; order.append(w)
    t={}
    inf=len(G)+1
    for v in reversed(order):
        for p in (0,1):
            for z in (0,1):
                dp=[z,inf]
                for w in G[v]:
                    if parent.get(w)!=v: continue
                    dp=[dp[0]+t[w,z,0], min(dp[1]+min(t[w,z,0],t[w,z,1]),dp[0]+t[w,z,1])]
                t[v,p,z]=min(dp) if p else dp[1]
    return min(t[root,0,0],t[root,0,1])


def metric(G):
    ds=dict(nx.all_pairs_shortest_path_length(G))
    ecc={v:max(d.values()) for v,d in ds.items()}; D=max(ecc.values())
    B={v for v in G if ecc[v]==D}; r=min(ecc.values())
    e=max(min(ds[v][b] for b in B) for v in G)
    return r,e,B


def girth(G):
    if nx.is_tree(G): return float('inf')
    ans=float('inf')
    for u,v in list(G.edges):
        G.remove_edge(u,v)
        try: ans=min(ans,1+nx.shortest_path_length(G,u,v))
        except nx.NetworkXNoPath: pass
        G.add_edge(u,v)
    return ans


def M(k): return k+2*(k//2)


def envelope(k,g):
    return M(k)-int(k in (4,5) or (k==2 and g>=4) or (k==8 and g>=8))


def min_order(k,g):
    return envelope(k,g)+1+(int(g>=4)+int(g>=6) if k==8 and g<8 else 0)


def spider(lengths):
    G=nx.Graph(); G.add_node((0,0)); z=(0,0)
    for i,L in enumerate(lengths,1):
        G.add_edge(z,(i,1))
        G.add_edges_from(((i,j),(i,j+1)) for j in range(1,L))
    return G


def sharp_tree(k):
    if k in (2,4,5,8): return nx.path_graph(M(k))
    for a in range(k+1):
        for b in range(a+1):
            if k%2==0 and b<a and 4*a+2*b+2==k:
                return spider((4*a+1,4*a+1,4*b+2))
            if k%2==1 and 4*a+2*b+3==k:
                return spider((4*a+2,4*a+2,4*b+1))
    raise AssertionError(k)


def ear(k,j):
    G=spider((6,5,5) if k==8 else (2,1,1))
    path=[(1,1)]+[(4,i) for i in range(1,j)]+[(3,j)]
    G.add_edges_from(zip(path,path[1:]))
    S={(0,0),(1,1)}
    if k==8: S|={(1,4),(1,5),(2,3),(2,4),(3,3),(3,4)}
    assert total(G,S) and len(S)==k
    return G


def inspect(G,k):
    r,e,B=metric(G); g=girth(G)
    assert r+e<=envelope(k,g),(k,g,r,e,G.edges)
    assert r+e<=len(G)-1
    if r+e==envelope(k,g): assert len(G)>=min_order(k,g)
    if nx.is_bipartite(G): assert r+e<=envelope(k,float('inf'))
    return r+e==envelope(k,g)


def main():
    counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G): continue
        k=gamma(G); counts['atlas']+=1
        counts['atlas extremal']+=inspect(G,k)
    for n in range(2,15):
        for G in nx.nonisomorphic_trees(n):
            counts['trees']+=1; k=gamma_tree(G)
            counts['tree extremal']+=inspect(G,k)
    for k in range(2,201):
        G=sharp_tree(k); assert gamma_tree(G)==k
        r,e,_=metric(G); assert r+e==envelope(k,float('inf'))
        assert len(G)==min_order(k,float('inf')); counts['sharp trees']+=1
    for k,j in [(2,1),(8,1),(8,2),(8,3)]:
        G=ear(k,j); assert gamma(G)==k; g=girth(G)
        assert g==2*j+1 and len(G)==min_order(k,g)
        r,e,_=metric(G); assert r+e==M(k)
        counts['sharp ears']+=1
    # Enumerate every one-vertex extension of the two fixed shortest paths
    # via one additional edge, to test uniqueness at girth four and five.
    Y=spider((6,5,5)); selected={(0,0),(1,1),(1,4),(1,5),(2,3),(2,4),(3,3),(3,4)}
    target=ear(8,2)
    # Fix the attachment of the extra vertex in the TDS. Every other
    # neighbor in Y must be within tree distance 3 of its attachment.
    for p in selected:
        eligible=[v for v in Y if v!=p and 2<=nx.shortest_path_length(Y,p,v)<=3]
        for t in range(1,len(eligible)+1):
            for Q in combinations(eligible,t):
                G=Y.copy(); w=(4,0); G.add_edge(w,p); G.add_edges_from((w,v) for v in Q)
                if girth(G)<4: continue
                counts['one-leaf extensions']+=1
                r,e,_=metric(G)
                if r+e==16:
                    assert nx.is_isomorphic(G,target)
                    counts['sharp one-leaf extensions']+=1
    print(dict(counts))

if __name__=='__main__': main()
