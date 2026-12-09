"""Constructive tests for overlapping two-label exceptions; analytic proof independent."""
import random
import networkx as nx

def data(G,S):
    S=tuple(S);R=set(G)-set(S);P={s:set() for s in S};E={}
    for v in R:
        L=tuple(s for s in S if not G.has_edge(s,v))
        assert L
        if len(L)==1:P[L[0]].add(v)
        else:E[v]=L
    A={(v,s):set(G[v]) & P[s] for v,L in E.items() for s in L}
    return R,P,E,A

def min_degree_coloring(G,S):
    R,P,E,A=data(G,S)
    if any(len(L)!=2 for L in E.values()):return None
    incidence={s:[v for v,L in E.items() if s in L] for s in S}
    if any(len(vs)>2 for vs in incidence.values()):return None
    colors={s:s for s in S}
    for s,ps in P.items():colors.update({p:s for p in ps})
    for p in R-set(E):
        s=colors[p]
        missing=sum(not G.has_edge(p,q) for t,ps in P.items() if t!=s for q in ps)
        assert missing<=sum(G.has_edge(p,v) for v in incidence[s])
    witnesses=[];parallel=set();merged=set();positive={};zero=[];ties=[]
    def rect(v):
        i,j=E[v];B,C=A[v,i],A[v,j]
        for a in B:
            for b in P[j]:
                if G.has_edge(a,b):return {a,b},C
        for a in P[i]:
            for b in P[j]:
                if G.has_edge(a,b):return {a,b},B
        raise AssertionError('no cross edge')
    def cross(i,j):return any(G.has_edge(a,b) for a in P[i] for b in P[j])
    def merge(i,j,vs):
        colors[j]=i
        for p in P[i]|P[j]:colors[p]=j
        for v in vs:colors[v]=i
        merged.update((i,j))
    # For parallel components under (3), a simpler min-side routine suffices.
    # Heavy in one exception forces identical size-two neighbor sets in both;
    # then the exceptions are nonadjacent. Otherwise both minima <=1.
    for v,(i,j) in E.items():
        if v in parallel:continue
        dup=[w for w in incidence[i] if w!=v and set(E[w])=={i,j}]
        if not dup:continue
        w=dup[0];parallel.update((v,w))
        if not cross(i,j):merge(i,j,(v,w));continue
        for u in (v,w):colors[u]=min(E[u],key=lambda t:len(A[u,t]))
        cost=sum(len(A[u,colors[u]]) for u in (v,w)) + int(colors[v]==colors[w] and G.has_edge(v,w))
        if cost>2:
            u=max((v,w),key=lambda x:min(len(A[x,s]) for s in E[x]))
            T,B=rect(u);assert len(B)>=cost-2;witnesses.append((T,B))
    for v,L in E.items():
        if v in parallel:continue
        i,j=sorted(L,key=lambda s:len(A[v,s]));m=len(A[v,i]);M=len(A[v,j])
        if m==0:zero.append((v,i));continue
        assert M<=2
        positive[v]=(i,j,m,M)
    for v,(i,j,m,M) in positive.items():
        if m==2:
            assert all(w==v or w not in positive for s in (i,j) for w in incidence[s])
            if cross(i,j):colors[v]=i;witnesses.append(rect(v))
            else:merge(i,j,(v,))
        elif M==2:
            assert all(w==v or w not in positive for w in incidence[i]);colors[v]=i
        else:ties.append(v)
    graph=nx.Graph();graph.add_nodes_from(('e',v) for v in ties)
    for v in ties:
        for s in E[v]:graph.add_edge(('e',v),('s',s))
    match=nx.algorithms.bipartite.maximum_matching(graph,top_nodes={('e',v) for v in ties})
    for v in ties:colors[v]=match['e',v][1]
    for v,s in zero:
        assert s not in merged;colors[v]=s
    used=set()
    for T,B in witnesses:
        assert not (T|B)&used and not T&B and len(T)==2
        assert G.has_edge(*T)
        assert all(not G.has_edge(x,y) for x in T for y in B)
        used|=T|B
    cost=sum(colors[x]==colors[y] for x,y in G.edges())
    assert cost<=len(E)+sum(len(B) for T,B in witnesses),(list(G.edges()),S,cost,len(E),witnesses)
    return len(E),cost,len(witnesses)

def run(G):
    qs=list(nx.find_cliques(G));S=max(qs,key=lambda q:(len(q),-sum(G.degree(x) for x in q)))
    return min_degree_coloring(G,S)

def main():
    stats=[0,0,0,0]
    for G in nx.graph_atlas_g():
        if not G:continue
        val=run(G)
        if val is not None:
            stats[0]+=1;stats[1]+=val[0]>0;stats[2]+=val[0]>=2;stats[3]+=val[2]
    print('atlas [qualified, exceptions, multiple exceptions, witnesses]',stats)
    rng=random.Random(3510);stats=[0,0,0,0]
    for _ in range(12000):
        n=rng.randrange(8,19);G=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32))
        val=run(G)
        if val is not None:
            stats[0]+=1;stats[1]+=val[0]>0;stats[2]+=val[0]>=2;stats[3]+=val[2]
    print('random [qualified, exceptions, multiple exceptions, witnesses]',stats)
if __name__=='__main__':main()
