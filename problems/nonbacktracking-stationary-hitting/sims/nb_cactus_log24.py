#!/usr/bin/env python3
"""Exact diagnostics for the all-cactus logarithmic lower bound.
Requires networkx and the existing exact directed-arc solver.
"""
from fractions import Fraction as Q
from random import Random
import networkx as nx
from nb_cactus_critic import direct_gaps


def side(tree, lengths, masses, a, b):
    seen={a}; stack=[b]; count=0; nodes=set()
    while stack:
        v=stack.pop();seen.add(v);nodes.add(v);count+=masses[v]
        for u in tree[v]:
            if u not in seen:
                count+=lengths[tuple(sorted((u,v)))];stack.append(u)
    return count,nodes


def impurity(tree,lengths,masses):
    m=sum(lengths.values())+sum(masses.values())
    f=lambda t:2*t*(m-t)
    total=0
    for u,v in tree.edges:
        e=tuple(sorted((u,v)));a,_=side(tree,lengths,masses,u,v)
        total+=sum(f(a+j) for j in range(1,lengths[e]))
    for v in tree:
        if masses[v]:continue
        ports=[side(tree,lengths,masses,v,u)[0]+lengths[tuple(sorted((v,u)))] for u in tree[v]]
        assert sum(ports)==m
        total+=m*m-sum(x*x for x in ports)
    return Q(total,m*m)


def transfer_tests(rng):
    graphs=moves=0
    for s in range(3,10):
        for tree in nx.nonisomorphic_trees(s):
            edges=[tuple(sorted(e)) for e in tree.edges];leaves={v for v in tree if tree.degree(v)==1}
            for _ in range(4):
                masses={v:(rng.randint(3,9) if tree.degree(v)<=2 or rng.randrange(2) else 0) for v in tree}
                lengths={e:rng.randint(1,6) for e in edges};m=sum(lengths.values())+sum(masses.values())
                base=impurity(tree,lengths,masses);graphs+=1
                for u,v in edges:
                    if u in leaves or v in leaves or lengths[(u,v)]==1:continue
                    a,ss=side(tree,lengths,masses,u,v)
                    if 2*a>m-lengths[(u,v)]:a,ss=side(tree,lengths,masses,v,u)
                    for leaf in ss&leaves:
                        arm=tuple(sorted((leaf,next(iter(tree[leaf])))))
                        new=lengths.copy();new[(u,v)]-=1;new[arm]+=1
                        assert impurity(tree,new,masses)<=base
                        moves+=1
    print(f'{graphs} weighted skeletons, {moves} exact singleton transfers PASS')


def cycle_tests(rng):
    rows=0
    for n in range(3,41):
        for _ in range(20):
            ds=[rng.choice([2,2,2,3,4,5,8,17]) for _ in range(n)]
            if max(ds)==2:ds[0]=3
            rho=[Q(1,2)-Q(1,d) for d in ds];T=2*sum(rho);b=sum(d>=3 for d in ds)
            # Rotate every possible entrance to position zero.
            for root in range(n):
                r=Q(0);A=Q(0)
                for j in range(1,n):
                    u,v=(root+j-1)%n,(root+j)%n;r+=rho[u]+rho[v]
                    A+=Q(1,2)-(2*r-T)**2/(2*T*(T+Q(2,ds[v])))
                assert A>=max(Q(3,8),Q(b,32))
                rows+=1
    print(f'{rows} exact cycle branch-charge cases PASS')


def add_cycle(G,z,c):
    old=z
    for _ in range(c-1):
        v=len(G);G.add_edge(old,v);old=v
    G.add_edge(old,z)


def cap_bridge(G,z,c=3,ell=0):
    old=z
    for _ in range(ell+1):
        v=len(G);G.add_edge(old,v);old=v
    add_cycle(G,old,c)
    return old


def verify_graph(G):
    n=len(G);m=G.number_of_edges();adj=[list(G[v]) for v in range(n)]
    gaps=direct_gaps(adj);f=[Q(1,2)-x for x in gaps];F=sum(f)
    cycles=[set(x) for x in nx.biconnected_components(G) if len(x)>=3]
    C=len(cycles);bridges=list(nx.bridges(G));H=G.copy();H.remove_edges_from(bridges)
    comps=list(nx.connected_components(H));cid={v:i for i,S in enumerate(comps) for v in S}
    T=nx.Graph();T.add_nodes_from(range(len(comps)));T.add_edges_from((cid[u],cid[v]) for u,v in bridges)
    leaves=[i for i in T if T.degree(i)==1];L=len(leaves)
    chosen=[];reserved=set()
    for i in leaves:
        for cyc in cycles:
            if cyc<=comps[i] and sum(G.degree(v)>2 for v in cyc)==1:
                chosen.append(cyc);reserved.update(sorted(v for v in cyc if G.degree(v)==2)[:2]);break
        else:raise AssertionError('no terminal cycle')
    R={v for v in G if G.degree(v)==2 and len(comps[cid[v]])>1}-reserved
    Rf=sum(f[v] for v in R)
    P=sum(Q((d-2)*(d-3),6*d) for _,d in G.degree)
    bcyc=sum(sum(G.degree(v)>=3 for v in cyc) for cyc in cycles if cyc not in chosen)
    B=sum(f[v]+Q(1,2)-Q(1,G.degree(v)) for v in G if len(comps[cid[v]])==1)
    rhs=Q(2*L,3)+Q(C-L,240)+P+Q(bcyc,640)+Rf/20+B-3
    assert F>=rhs
    print(f'cactus n={n}, cycles={C}, leaves={L}, selected={len(R)}, deficit={F} PASS')


def main():
    rng=Random(2412);transfer_tests(rng);cycle_tests(rng)
    G=nx.Graph();G.add_node(0);add_cycle(G,0,3);add_cycle(G,0,4);verify_graph(G)
    G=nx.Graph();G.add_node(0);add_cycle(G,0,4)
    for z in (0,1,2):cap_bridge(G,z,3)
    verify_graph(G)
    G=nx.Graph();G.add_node(0);add_cycle(G,0,3);z=cap_bridge(G,1,3,1);add_cycle(G,z,3);cap_bridge(G,2,4);verify_graph(G)
    G=nx.Graph();G.add_node(0)
    for c in (3,4,3,3):cap_bridge(G,0,c)
    verify_graph(G)

if __name__=='__main__':main()
