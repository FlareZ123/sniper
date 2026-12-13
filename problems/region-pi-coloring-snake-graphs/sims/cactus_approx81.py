#!/usr/bin/env python3
"""Minimum-leaf dual with a constant-factor guarantee on leaf crowding.
Companion to cactus_leaf81.py. The explicit witness attains the exact
minimum leaf count and has b(T) <= 6 B, where every feasible T has b(T)>=B.
Requires Python 3 + NetworkX. See manuscript for the all-order proof.
"""
from collections import defaultdict
from itertools import permutations
import argparse, random
import networkx as nx
from cactus_leaf81 import data, min_leaves, feasible, random_cactus


def reduced(G):
    cycles, incident, bridges, active, act_occ, terminal = data(G)
    q = {v:len(incident[v]) for v in G}
    active_ids = set(j for ids in active.values() for j in ids)
    off = nx.Graph()
    off.add_nodes_from(v for v in G if not q[v] and active[v])
    off.add_edges_from((u,v) for j,(u,v) in enumerate(bridges)
                       if j in active_ids and not q[u] and not q[v])
    # Bridge hubs are the connected off-cycle active bridge components,
    # with a separate two-port hub for each direct cyclic--cyclic bridge.
    hubs, port_hub = [], {}
    for K in nx.connected_components(off):
        B = []
        for j,(u,v) in enumerate(bridges):
            if j in active_ids and ((u in K and q[v]) or (v in K and q[u])):
                x = v if u in K else u
                B.append(x); port_hub[x,j] = len(hubs)
        assert len(B)>=2
        hubs.append(B)
    for j,(u,v) in enumerate(bridges):
        if j in active_ids and q[u] and q[v]:
            port_hub[u,j]=port_hub[v,j]=len(hubs)
            hubs.append([u,v])
    v_hubs={v:[port_hub[v,j] for j in active[v]] if q[v] else [] for v in G}
    J=nx.Graph()
    for i,vs in enumerate(act_occ):
        for v in vs: J.add_edge(('C',i),('v',v))
    for j,vs in enumerate(hubs):
        for v in vs: J.add_edge(('B',j),('v',v))
    if len(cycles)>=2:
        assert nx.is_tree(J)
        assert all(J.degree(('C',i))>=1 for i in range(len(cycles)))
        assert all(len(set(v_hubs[v]))==len(v_hubs[v]) for v in G)
    nonterm={i for i,vs in enumerate(act_occ) if len(vs)>=2}
    s=defaultdict(int); w=defaultdict(int)
    for v in G:
        if q[v]==2 and len(terminal[v])==1 and not v_hubs[v]:
            i=next(i for i in incident[v] if i in nonterm)
            s[i]+=1
        if q[v]==1 and len(terminal[v])==1 and len(v_hubs[v])==1:
            w[v_hubs[v][0]]+=1
    W={i:s[i]+sum(w[j] for v in act_occ[i] if q[v]==1 for j in v_hubs[v])
       for i in nonterm}
    S={v:sum(w[j] for j in v_hubs[v]) for v in G if q[v]}
    B=max([1]+list(w.values())+[(x+1)//2 for x in W.values()]+
          [(x+q[v])//(q[v]+1) for v,x in S.items()])
    return (cycles,incident,bridges,active,act_occ,terminal,q,hubs,port_hub,
            v_hubs,J,nonterm,s,w,W,S,B)


def balanced(hub_ids,positions,w,first_last=False):
    if not hub_ids: return {}
    load={p:0 for p in positions}; assignment={}
    for i,j in enumerate(hub_ids):
        p=positions[-1] if i==0 and first_last else min(positions,key=lambda p:load[p])
        assignment[j]=p; load[p]+=w[j]
    return assignment


def construct(G):
    (cycles,incident,bridges,active,act_occ,terminal,q,hubs,port_hub,
     v_hubs,J,nonterm,s,w,W,S,B)=reduced(G)
    n=len(cycles)
    if n==0: return nx.empty_graph(1),[],0
    if n==1: return nx.path_graph(2),[(0,1)],0
    # Root at a continuing cycle when possible, else a bridge hub, else the
    # unique active cyclic vertex of a bouquet.
    root=('C',min(nonterm)) if nonterm else ('B',0) if hubs else next(v for v in J if v[0]=='v')
    parent={root:None}
    for u,v in nx.bfs_edges(J,root): parent[v]=u
    root_side={v:(i%2) for i,(_,v) in enumerate(J[root])} if root[0]=='C' else {}
    paths={v:list(incident[v]) for v in G}; ports={}; flips={}
    for node,p in parent.items():
        if node[0]!='v': continue
        v=node[1]; path=list(incident[v]); b=v_hubs[v]
        if p is None:
            assert not b and not nonterm
            paths[v]=path
        elif p[0]=='C':
            C=p[1]; assert C in nonterm
            others=[i for i in path if i!=C]
            cont=[i for i in others if i in nonterm]
            if cont:
                last=cont[-1]; others.remove(last); others.append(last)
            paths[v]=[C]+others
            desired=root_side[v] if p==root else 1
            flips[v,C]=1-desired
            loc=balanced(b,list(range(2,q[v]+1)) if q[v]>=2 else [1],w,
                         first_last=bool(b and not cont and q[v]>=2))
            ports.update({(v,j):pos for j,pos in loc.items()})
        else:
            incoming=p[1]; cont=[i for i in path if i in nonterm]
            if cont:
                last=cont[-1]; path.remove(last); path.append(last)
            paths[v]=path; ports[v,incoming]=0
            outgoing=[j for j in b if j!=incoming]
            loc=balanced(outgoing,list(range(1,q[v]+1)),w,
                         first_last=bool(outgoing and not cont))
            ports.update({(v,j):pos for j,pos in loc.items()})
    uf=nx.utils.UnionFind()
    for v,path in paths.items():
        for i in range(len(path)+1): uf[('v',v,i)]
        for i,C in enumerate(path):
            f=flips.get((v,C),0)
            for k in range(2): uf.union(('v',v,i+k),('C',C,k^f))
    for j,(u,v) in enumerate(bridges):
        pos=[]
        for x in (u,v):
            Bx=port_hub.get((x,j))
            pos.append(ports[x,Bx] if Bx is not None else 0)
        uf.union(('v',u,pos[0]),('v',v,pos[1]))
    labels=[(uf[('C',i,0)],uf[('C',i,1)]) for i in range(n)]
    T=nx.Graph(labels)
    assert nx.is_tree(T) and len(T)==n+1 and len(T.edges)==n
    assert feasible(T,labels,G,cycles,incident,bridges)
    return T,labels,B


def crowd(T):
    return max((sum(T.degree(w)==1 for w in T[v]) for v in T),default=0)


def check(G,brute=False):
    T,labels,B=construct(G)
    L=sum(d==1 for _,d in T.degree()); b=crowd(T)
    assert L==min_leaves(G),(list(G.edges()),L,min_leaves(G))
    if len(T)>=3:
        assert b<=6*B,(list(G.edges()),b,B)
    if brute and len(T)>=3:
        cycles,incident,bridges,*_=data(G)
        # Exhaustively check the lower bound against all feasible
        # edge-labeled tree types, not only minimum-leaf realizations.
        for X in nx.nonisomorphic_trees(len(T)):
            if crowd(X)>=B: continue
            for ls in permutations(X.edges()):
                assert not feasible(X,ls,G,cycles,incident,bridges),(list(G.edges()),B,crowd(X))
    return b,B


def stress_family(rng,m,kind):
    G=nx.Graph(); G.add_node(0)
    if kind==0:
        # One central cycle with a separate triangular arm at each vertex.
        nx.add_cycle(G,list(range(m)))
        for v in range(m):
            a=len(G); nx.add_cycle(G,[v,a,a+1])
    elif kind==1:
        # Bridge hub with m short terminal arms.
        for i in range(m):
            a=len(G); G.add_edge(0,a); nx.add_cycle(G,[a,a+1,a+2])
    else:
        # Multiple bridge hubs at many vertices of a long cycle, with
        # differing arm weights and some additional local cycles.
        nx.add_cycle(G,list(range(m)))
        for v in range(m):
            if v%2:
                a=len(G); nx.add_cycle(G,[v,a,a+1])
            for j in range(1+v%3):
                z=len(G); G.add_edge(v,z)
                for i in range(1+rng.randrange(8)):
                    a=len(G); G.add_edge(z,a); nx.add_cycle(G,[a,a+1,a+2])
    return G


def main():
    p=argparse.ArgumentParser(); p.add_argument('--seed',type=int,default=8152)
    p.add_argument('--small',type=int,default=400); p.add_argument('--large',type=int,default=200)
    a=p.parse_args(); rng=random.Random(a.seed); atlas=0; ratio=0
    def run(G,brute=False):
        nonlocal ratio
        b,B=check(G,brute)
        if B: ratio=max(ratio,b/B)
    for G in nx.graph_atlas_g():
        if len(G) and nx.is_connected(G):
            try: data(G)
            except ValueError: continue
            run(G,True); atlas+=1
    for _ in range(a.small): run(random_cactus(rng,rng.randrange(2,7)),True)
    for _ in range(a.large): run(random_cactus(rng,rng.randrange(7,61),40))
    for m in (3,5,10,20,50):
        for kind in range(3): run(stress_family(rng,m,kind))
    print(f'PASS atlas {atlas}; random exact {a.small}; larger {a.large}; 15 stress; max b/B {ratio:g}; seed {a.seed}')

if __name__=='__main__': main()
