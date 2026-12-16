"""Diagnostic for Agent25's signed face-deletion theorem (NetworkX 3.6.1)."""
import networkx as nx
import itertools, random
from functools import lru_cache

def face_data(G, neg):
    ok, emb = nx.check_planarity(G)
    assert ok
    seen=set(); faces=[]
    for u,v in emb.edges():
        if (u,v) not in seen:
            faces.append(emb.traverse_face(u,v,seen))
    if not faces: faces=[list(G)]
    inc={v:set() for v in G}; odd=0
    for i,face in enumerate(faces):
        for v in face: inc[v].add(i)
        if sum(frozenset((u,v)) in neg for u,v in zip(face,face[1:]+face[:1]))%2: odd|=1<<i
    return inc,odd,len(faces)

def balanced(G, neg, deleted):
    col={}
    for s in G:
        if s in deleted or s in col: continue
        col[s]=0; q=[s]
        for u in q:
            for v in G[u]:
                if v in deleted: continue
                c=col[u]^(frozenset((u,v)) in neg)
                if v in col:
                    if col[v]!=c:return False
                else: col[v]=c;q.append(v)
    return True

def face_even(inc,odd,nf,deleted):
    parent=list(range(nf))
    def root(x):
        while x!=parent[x]:x=parent[x]
        return x
    for v in deleted:
        fs=list(inc[v])
        if fs:
            r=fs[0]
            for f in fs[1:]:parent[root(f)]=root(r)
    parity=[0]*nf
    for f in range(nf):
        if odd>>f&1:parity[root(f)]^=1
    return not any(parity)

def pair_cost(inc,odd,nf):
    adj=nx.Graph();adj.add_nodes_from(range(nf))
    for fs in inc.values():adj.add_edges_from(itertools.combinations(fs,2))
    ts=[f for f in range(nf) if odd>>f&1]
    d={f:nx.single_source_shortest_path_length(adj,f) for f in ts}
    @lru_cache(None)
    def dp(mask):
        if not mask:return 0
        i=(mask&-mask).bit_length()-1
        rest=mask^(1<<i)
        return min((d[ts[i]].get(ts[j],10**8)+dp(rest^(1<<j)) for j in range(len(ts)) if rest>>j&1),default=10**8)
    return dp((1<<len(ts))-1)

def matchings(G):
    edges=list(map(frozenset,G.edges))
    def rec(i,used,M):
        if i==len(edges):
            yield frozenset(M);return
        yield from rec(i+1,used,M)
        e=edges[i]
        if not e&used:yield from rec(i+1,used|e,M+[e])
    return rec(0,set(),[])

def run():
    gs=0; sign=0; subsets=0; low=0; rng=random.Random(25)
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G) or not nx.check_planarity(G)[0]:continue
        gs+=1
        ms=list(matchings(G))
        if len(G)>6:ms=rng.sample(ms,min(8,len(ms)))
        for neg in ms:
            inc,odd,nf=face_data(G,neg)
            cost=len(G)
            for k in range(len(G)+1):
                for X in itertools.combinations(G,k):
                    b=balanced(G,neg,set(X));f=face_even(inc,odd,nf,X)
                    assert b==f
                    subsets+=1
                    if b:cost=min(cost,k)
            if max(map(len,inc.values()))<=3:
                assert pair_cost(inc,odd,nf)==cost
                low+=1
            sign+=1
    return gs,sign,subsets,low

if __name__=="__main__":
    print("graphs, signed instances, deletion checks, low-arity comparisons:",run())
    print("PASS")
