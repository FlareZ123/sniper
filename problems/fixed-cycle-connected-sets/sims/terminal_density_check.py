"""Finite diagnostics for the terminal deficit gap, stability and compatibility.
Requires NetworkX. Analytic theorems do not depend on these finite tests.
"""
from fractions import Fraction as F
from itertools import combinations
import networkx as nx


def paths(G,u,v):
    return list(nx.all_simple_paths(G,u,v))


def cycles(G):
    count=0
    for a in G:
        def dfs(p,s):
            nonlocal count
            for z in G[p[-1]]:
                if z==a and len(p)>=3 and p[1]<p[-1]:count+=1
                elif z>a and z not in s:dfs(p+[z],s|{z})
        dfs([a],{a})
    return count


def loss_profile(G,u,v):
    V=[i for i in G if i not in (u,v)];r=len(V)
    a=b=c=0
    for mask in range(1<<r):
        S=[V[i] for i in range(r) if mask>>i&1]
        a+=not nx.is_connected(G.subgraph(S+[u]))
        b+=not nx.is_connected(G.subgraph(S+[v]))
        c+=not all(u in Q or v in Q for Q in nx.connected_components(G.subgraph(S+[u,v])))
    return F(a,2**r),F(b,2**r),F(c,2**r)


def stability_constant(delta):
    return F(1,2**(3+6*delta+delta*(delta+1)//2))


def deletion_tree(G,v):
    H=G.copy();H.remove_node(v)
    return nx.is_tree(H)


def terminal_tests():
    cases=eq=gap3=stable=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):continue
        d=cycles(G)
        for u,v in combinations(G,2):
            J=G.copy();J.add_edge(u,v)
            if not nx.is_biconnected(J):continue
            pp=paths(G,u,v);p=len(pp);deficit=p*(p-1)//2-d
            assert deficit==0 or deficit>=3
            cases+=1
            gap3+=deficit==3
            if deficit:continue
            eq+=1
            delta=len(G)-2-p
            assert delta>=-1
            if delta<0:continue
            du,dv,db=loss_profile(G,u,v);g=du+dv+db-(1-F(1,2**delta))
            assert g>=0
            if G.has_edge(u,v):assert g>=F(1,2**(delta+1))
            if delta>=2:assert g>0
            if g<stability_constant(delta):
                assert not G.has_edge(u,v)
                assert deletion_tree(G,u) or deletion_tree(G,v)
                if du<stability_constant(delta):assert deletion_tree(G,u)
                if dv<stability_constant(delta):assert deletion_tree(G,v)
                stable+=1
    return cases,eq,gap3,stable


def disjoint_tests():
    unique=checked=0
    for K in nx.graph_atlas_g():
        if len(K)<4:continue
        ps={}
        for a,b in combinations(K,2):
            ps[a,b]=ps[b,a]=[sum(1<<z for z in p) for p in paths(K,a,b)]
        for a,b,c,d in combinations(K,4):
            for (a,b),(c,d) in [((a,b),(c,d)),((a,c),(b,d)),((a,d),(b,c))]:
                cross=0
                for pair1,pair2 in [((a,c),(b,d)),((a,d),(b,c))]:
                    for X in ps[pair1]:
                        for Y in ps[pair2]:
                            if not X&Y:cross+=1
                            if cross>=2:break
                        if cross>=2:break
                    if cross>=2:break
                if cross!=1:continue
                unique+=1
                J=K.copy();w=len(K)
                J.add_edges_from([(a,w),(b,w),(c,w+1),(d,w+1)])
                if not nx.is_biconnected(J):continue
                assert len(ps[a,b])==len(ps[c,d]),(K.edges,(a,b),(c,d))
                checked+=1
    return unique,checked


def main():
    a=terminal_tests();b=disjoint_tests()
    assert F(31,32)**22<F(1,2)
    assert F(15,16)**16<F(1,2)
    assert F(3,4)**3<F(1,2)
    assert F(31,32)**10<F(3,4)-F(1,2**7430)
    assert F(15,16)**11<F(1,2)-F(1,2**7429)
    print('terminal cases/equality/deficit3/stability:',a)
    print('unique disjoint common-cycle cases/2-connected checked:',b)
    print('scalar constants PASS')
if __name__=='__main__':main()
