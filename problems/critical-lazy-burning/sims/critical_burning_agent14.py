#!/usr/bin/env python3
"""Finite diagnostics for the critical lazy-burning manuscript (Python 3 + networkx)."""
from functools import lru_cache
from itertools import combinations
import networkx as nx


def bits(s):
    while s:
        t=s&-s; yield t.bit_length()-1; s^=t


def burn(E,S):
    while True:
        T=S
        for e in E:
            u=e&~S
            if u and not (u&(u-1)): T|=u
        if T==S: return S
        S=T


def optimum(n,E):
    allv=(1<<n)-1
    for k in range(n+1):
        seeds=[sum(1<<v for v in S) for S in combinations(range(n),k)]
        good=[S for S in seeds if burn(E,S)==allv]
        if good: return k,good
    raise AssertionError('no optimum')


def mis(G):
    n=len(G); A=[sum(1<<v for v in G[u]) for u in range(n)]
    @lru_cache(None)
    def go(S):
        if not S:return 0,0
        u=max(bits(S),key=lambda v:(S&A[v]).bit_count()); flag=1<<u
        a,ca=go(S^flag)
        b,cb=go(S&~(flag|A[u])); b+=1; cb|=flag
        if a>b:return a,ca
        if b>a:return b,cb
        return a,ca&cb
    return go((1<<n)-1)


def degree5(G):
    J=nx.Graph(); P=[]; offset=0
    for v in range(len(G)):
        d=max(1,G.degree(v)); p=list(range(len(J),len(J)+d)); J.add_nodes_from(p); P.append(p)
        for i in range(d-1):
            x=len(J); J.add_edges_from([(x,x+1),(x,p[i]),(x,p[i+1]),(x+1,p[i]),(x+1,p[i+1])]); offset+=1
    for u,v in G.edges():
        a=sorted(G[u]).index(v); b=sorted(G[v]).index(u); J.add_edge(P[u][a],P[v][b])
    return J,P,offset


def path_hypergraph(G,L=3):
    # Rules N(v) -> v, plus redundant two-pair connectors between components.
    raw=[]
    for v in range(len(G)):
        raw.append([v]+[u for u in G[v] for _ in range(2)])
    reps=[min(C) for C in nx.connected_components(G)]
    for u,v in zip(reps,reps[1:]):raw.append([u,u,v,v])
    occ=[[] for _ in G]; allocated=[[] for _ in raw]
    for i,e in enumerate(raw):
        for v in e:occ[v].append(i)
    n=0; groups=[]; E=[]
    for v in range(len(G)):
        size=1+L*(len(occ[v])-1); group=list(range(n,n+size)); n+=size; groups.append(group)
        E += [(1<<a)|(1<<b) for a,b in zip(group,group[1:])]
        for j,i in enumerate(occ[v]):allocated[i].append(group[j*L])
    E += [sum(1<<v for v in e) for e in allocated]
    return n,E,groups


def incidence(n,E):
    I=nx.Graph(); I.add_nodes_from(range(n+len(E)))
    for i,e in enumerate(E):I.add_edges_from((v,n+i) for v in bits(e))
    return I


def graph_checks():
    count=0; patterns=0; deletions=0
    for G in nx.graph_atlas_g():
        if not 1<=len(G)<=5:continue
        G=nx.convert_node_labels_to_integers(G); p=len(G); a,core=mis(G)
        J,P,offset=degree5(G); aa,cc=mis(J)
        assert aa==a+offset and max(dict(J.degree()).values(),default=0)<=5
        assert cc==sum(1<<v for u in bits(core) for v in P[u])
        n,E,groups=path_hypergraph(G); full=(1<<n)-1
        I=incidence(n,E); assert nx.is_connected(I) and max(I.degree(v) for v in range(n))<=3
        assert all((e&f).bit_count()<=1 for e,f in combinations(E,2))
        assert nx.girth(I)>=8
        good=[]
        for S in range(1<<p):
            B=sum(1<<groups[v][0] for v in bits(S)); ok=burn(E,B)==full
            assert ok==all(S>>u&1 or S>>v&1 for u,v in G.edges()); patterns+=1
            if ok:good.append(S)
        k=min(s.bit_count() for s in good); assert k==p-a
        for v,C in enumerate(groups):
            expected=k-(not bool(core>>v&1))
            for x in C:
                # Explicit vertex-deletion trace; one seed per intact group suffices.
                trace=[e&~(1<<x) for e in E if e&~(1<<x)]
                b=min(s.bit_count() for s in range(1<<p) if not(s>>v&1) and burn(trace,sum(1<<groups[w][0] for w in bits(s)))==(full^(1<<x)))
                assert b==expected; deletions+=1
        count+=1
    print('atlas graphs',count,'literal seed patterns',patterns,'literal vertex deletions',deletions,flush=True)


def root_multigraph(n,E):
    m=len(E); R=nx.MultiGraph(); R.add_nodes_from(range(m+1))
    for v in range(n):
        ends=[i for i,e in enumerate(E) if e>>v&1]; assert len(ends)<=2
        ends += [m]*(2-len(ends)); R.add_edge(*ends,key=v)
    return R


def dual_degree_checks():
    cases=0; sat=0
    for n in range(1,5):
        allv=(1<<n)-1; edges=list(range(1,1<<n))
        for mask in range(1<<len(edges)):
            E=[edges[i] for i in bits(mask)]
            if any(sum(bool(e>>v&1) for e in E)>2 for v in range(n)):continue
            k,good=optimum(n,E); crit=all(any(s>>v&1 for s in good) for v in range(n))
            R=root_multigraph(n,E); assert k==n-len(R)+nx.number_connected_components(R)
            assert crit==(not list(nx.bridges(R)))
            for S in range(1<<n):
                Q=R.copy()
                for u,v,x in list(Q.edges(keys=True)):
                    if S>>x&1: Q.remove_edge(u,v,key=x)
                forest=Q.number_of_edges()==len(Q)-nx.number_connected_components(Q)
                assert forest==(burn(E,S)==allv)
            cases+=1
        for m in range(0,n+1):
            for E in combinations(edges,m):
                k,good=optimum(n,E)
                if k!=n-m:continue
                crit=all(any(s>>v&1 for s in good) for v in range(n))
                rob=all(sum(sum(bool(E[i]>>v&1) for i in bits(T))==1 for v in range(n))>=2 for T in range(1,1<<m))
                assert crit==rob; sat+=1
    print('degree-at-most-two hypergraphs',cases,'saturated n-m hypergraphs',sat,flush=True)


def counterexample():
    n=4; E=[6,7,9,11]; k,good=optimum(n,E)
    assert k==1 and good==[1,2,4,8]
    for F in combinations(E,3):
        assert any(sum(sum(bool(e>>v&1) for e in T)==1 for v in range(n))<2 for j in range(1,4) for T in combinations(F,j))
    print('no common robust maximum edge family: verified',flush=True)

if __name__=='__main__':
    graph_checks(); dual_degree_checks(); counterexample()
