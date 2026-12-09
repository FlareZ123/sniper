import itertools as it
import networkx as nx
from functools import lru_cache

def rgs(n):
    def rec(a,m):
        if len(a)==n:
            yield tuple(a); return
        for x in range(m+2): yield from rec(a+[x],max(x,m))
    yield from rec([0],0)

P=list(rgs(8)); E=[(i,j) for i in range(3) for j in range(3,6) if (i,j)!=(0,3)]+[(0,6),(3,7)]
counts=[]
for delete in [None,(0,6),(0,4),(1,4)]:
    es=[e for e in E if e!=delete]
    N=[[b if a==i else a for a,b in es if i in (a,b)] for i in range(6)]
    split=[]
    for C in P:
        if not all(2*sum(C[i]==C[j] for j in N[i])>=len(N[i]) for i in range(6)): continue
        if len(set(C[:6]))==1: continue
        assert C[0]!=C[3] and set(C[:6])=={C[0],C[3]}
        S=frozenset(i for i in range(6) if C[i]==C[0])
        if delete==(0,4): assert S=={0} and C[6]==C[0]
        elif delete==(1,4):
            assert S in ({0,4},{0,2,4,5},{0,1,5},{0,2,4})
            assert C[6]==C[0] or C[7]==C[3]
        else: raise AssertionError((delete,C))
        split.append(C)
    counts.append(len(split))
assert counts==[0,0,3,7]
print('local partitions',len(P),'split counts',counts)

def cycle_oracle(F):
    masks=set()
    for s in F:
        def dfs(v,seen):
            for w in F[v]:
                if w==s and seen.bit_count()>=3: masks.add(seen)
                elif w>s and not (seen>>w&1): dfs(w,seen|1<<w)
        dfs(s,1<<s)
    @lru_cache(None)
    def c(S):
        return max([0]+[1+c(S^q) for q in masks if q&S==q])
    return c

def pair_oracle(F, split=None, force=None, omit=None):
    edges=list(map(frozenset,F.edges)); m=len(edges); inc={v:[] for v in F}
    for j,e in enumerate(edges):
        for v in e: inc[v].append(j)
    if split is not None:
        u,v=sorted(split); j=edges.index(frozenset(split)); inc[v].remove(j);inc[v].append(m)
        half={u:j,v:m};m+=1
    opts=[]
    for v in F:
        if v==omit: continue
        ps=list(it.combinations(inc[v],2))
        if force and v in force: ps=[p for p in ps if half[v] in p]
        opts.append(ps)
    best=0
    for pairs in it.product(*opts):
        par=list(range(m));k=m
        def find(a):
            while par[a]!=a:a=par[a]
            return a
        for a,b in pairs:
            a,b=find(a),find(b)
            if a!=b:par[a]=b;k-=1
        best=max(best,k)
    return best

roots=[nx.complete_graph(4),nx.complete_bipartite_graph(3,3),nx.circular_ladder_graph(3),nx.cubical_graph(),nx.circular_ladder_graph(4)]
roots += [nx.random_regular_graph(3,8,seed=s) for s in range(6)]
checks=0
for F in roots:
    n=len(F);m=F.number_of_edges();S=(1<<n)-1;c=cycle_oracle(F)
    assert pair_oracle(F)==m-n+c(S);checks+=1
    for u in F:
        assert pair_oracle(F,omit=u)==m-n+1+c(S^(1<<u));checks+=1
    for u,v in F.edges:
        for T in [{u},{v},{u,v}]:
            assert pair_oracle(F,split=(u,v),force=T)==m+1-n+c(S^sum(1<<w for w in T));checks+=1
print('root pair selection comparisons',checks)

F=nx.disjoint_union(nx.complete_graph(4),nx.complete_graph(4));F.remove_edge(0,1);F.add_edges_from([(0,8),(8,1)]);F.remove_edge(4,5);F.add_edges_from([(4,9),(9,5),(8,9)])
for F in roots+[F]:
    H=nx.Graph()
    for j,(u,v) in enumerate(F.edges):
        for i in range(3):
            H.add_edges_from([(('e',i,j),('v',i,u)),(('e',i,j),('v',i,v)),(('e',i,j),('a',i,j)),(('a',i,j),('x',j)),(('a',i,j),('y',j))])
    assert nx.is_connected(H) and nx.node_connectivity(H)==3
    assert all(d==3 for _,d in H.degree()) and nx.is_bipartite(H)
print('3-connected incidence checks',len(roots)+1)
