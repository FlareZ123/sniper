#!/usr/bin/env python3
"""Constructive tree-routing and pendant-reserve diagnostics (NetworkX 3.x)."""
from collections import defaultdict
from itertools import combinations, product
import random
import networkx as nx


def canon(e):
    return tuple(sorted(e))


def maximal(G, M):
    flat = [v for e in M for v in e]
    return (len(flat) == len(set(flat)) and all(G.has_edge(*e) for e in M)
            and all(u in flat or v in flat for u,v in G.edges()))


def route(F, H, M, tree_edges, owner, root, root_leaf=None, root_edge=None):
    """One fixed tree; root at original exposure or double-covered tree edge."""
    M = set(map(canon, M))
    T = nx.Graph(); T.add_edges_from((owner[u],owner[v], {'ports':(u,v)})
                                     for u,v in tree_edges)
    if not tree_edges: T.add_node(root)
    assert nx.is_tree(T)
    U = set(H) - {x for e in M for x in e}
    for e in tree_edges: assert canon(e) in M
    def port_at(u,v):
        a,b=T[u][v]['ports']; return a if owner[a]==u else b
    new=M-set(map(canon,tree_edges))
    if root_edge is None:
        assert root_leaf in U and owner[root_leaf]==root
        new.add(canon((root,root_leaf)))
        for u,v in nx.bfs_edges(T,root):
            new.add(canon((v,port_at(v,u))))
    else:
        u,v=root_edge; assert T.has_edge(u,v)
        new.add(canon((u,port_at(u,v))));new.add(canon((v,port_at(v,u))))
        S=T.copy();S.remove_edge(u,v)
        for r in (u,v):
            for a,b in nx.bfs_edges(S,r):new.add(canon((b,port_at(b,a))))
    assert len(new)==len(M)+1
    return new


def branching(q,L):
    """q separate odd cycles attached to distinct pendant branches of a trivalent tree."""
    assert q>=3 and L>=5 and L%2
    T=nx.star_graph(3)
    for _ in range(q-3):
        x=next(v for v in T if T.degree(v)==1)
        y=max(T)+1;z=y+1;T.add_edge(x,y);T.add_edge(x,z)
    branches=[]
    for leaf in list(v for v in T if T.degree(v)==1):
        parent=next(iter(T[leaf]));T.remove_edge(leaf,parent)
        branch=[leaf]
        for _ in range(L-2):
            x=max(T)+1;T.add_node(x);branch.append(x)
        T.add_edges_from(zip(branch,branch[1:]));T.add_edge(branch[-1],parent)
        branches.append(branch)
    k=len(T);assert k==L*q-2
    owner={k+3*c+j:c for c in range(k) for j in range(3)}
    slots={c:list(range(k+3*c,k+3*c+3)) for c in T}
    H=nx.Graph();H.add_nodes_from(owner); C=[];M=[];U=[]
    for a,b in T.edges():
        e=(slots[a].pop(),slots[b].pop());C.append(e);H.add_edge(*e);M.append(e)
    for branch in branches:
        v=[x for c in branch for x in slots[c]];assert len(v)==L
        H.add_edges_from(zip(v,v[1:]+v[:1]));U.append(v[0]);M+=list(zip(v[1::2],v[2::2]))
    F=H.copy();F.add_edges_from((c,x) for x,c in owner.items())
    return F,H,M,C,owner,U


def obstruction():
    """Two even P4s, whose unique projected path has no valid cut/root."""
    k=5; owner={k+3*c+j:c for c in range(k) for j in range(3)}
    p0,l1,r1,l2,r2,l3,r3,p4=5,8,9,11,12,14,15,17
    H=nx.Graph();H.add_nodes_from(owner)
    H.add_edges_from([(p0,l1),(l1,l2),(l2,r1),(l3,r2),(r2,r3),(r3,p4)])
    M=[(p0,l1),(r1,l2),(r2,l3),(r3,p4)]
    F=H.copy();F.add_edges_from((c,x) for x,c in owner.items())
    U=set(H)-{x for e in M for x in e}
    for e in [(i,i+1) for i in range(4)]:
        assert not maximal(F,route(F,H,M,M,owner,None,root_edge=e))
    for u in U: assert not maximal(F,route(F,H,M,M,owner,owner[u],root_leaf=u))


def reserve_trials():
    rng=random.Random(4218);cases=0; connected=0
    for d in range(3,7):
      for k in range(1,7):
        for _ in range(90):
          groups=[list(range(k+d*c,k+d*(c+1))) for c in range(k)]
          leaves=[v for g in groups for v in g]
          # Reserve two singleton leaves at the first center; distribute others in small cliques.
          pend=groups[0][:2];v=[x for x in leaves if x not in pend];rng.shuffle(v)
          parts=[[x] for x in pend]
          while v:
            p=rng.randint(1,min(d,len(v)));parts.append(v[:p]);v=v[p:]
          F=nx.Graph();F.add_nodes_from(range((d+1)*k))
          F.add_edges_from((c,x) for c,g in enumerate(groups) for x in g)
          for p in parts:F.add_edges_from(combinations(p,2))
          if not nx.is_connected(F):continue
          connected+=1
          comp={x:j for j,p in enumerate(parts) for x in p};sz=list(map(len,parts))
          q=0
          for picks in product(groups[0][2:],*groups[1:]):
            parity=[z%2 for z in sz]
            for x in picks:parity[comp[x]]^=1
            q=max(q,sum(parity))
          assert q>=k+1 and (q-(d-1)*k)%2==0
          assert ((d+1)*k-q)//2 <= (d*k+1)//2-1
          cases+=1
    return cases


if __name__=='__main__':
    n=0
    for q in range(3,21):
        for L in range(5,16,2):
            F,H,M,C,owner,U=branching(q,L)
            k=len(F)//4
            assert nx.is_connected(F) and max(dict(F.degree()).values())==3
            assert maximal(H,M)
            assert len(M)==(3*k-q)//2
            for u in U:
                R=route(F,H,M,C,owner,owner[u],root_leaf=u)
                assert maximal(F,R) and len(R)==(3*k-q)//2+1
                n+=1
    obstruction()
    print('PASS',n,'branching-tree routes, all roots in two-P4 obstruction excluded,',reserve_trials(),'connected reserve instances')
