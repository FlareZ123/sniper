#!/usr/bin/env python3
"""Finite checks for the refined danger predicate and subcubic obstruction.
Run next to atomic-flip-agent29.py; requires NetworkX.
"""
import argparse
import importlib
import itertools
import random
from collections import Counter
import networkx as nx
A = importlib.import_module('atomic-flip-agent29')


def closure(cheap, allv, h, comps, q, d=None):
    # Symmetric, synchronous rounds of forbidden-shore propagation.
    domains = [[c for c in comps[allv ^ hm] if c & q]
               for hm in range(allv+1) if hm.bit_count() == h-1]
    forbidden = set()
    rounds = 0
    while True:
        live = [[c for c in cs if not any(c & f == c for f in forbidden)] for cs in domains]
        if any(not cs for cs in live) or any((allv^f) in forbidden for f in forbidden):
            return False, rounds, forbidden, live
        nxt = forbidden | {s for s in cheap if any(all(not c&s for c in cs) for cs in live)}
        if nxt == forbidden or d is not None and rounds >= d:
            return True, rounds, forbidden, live
        forbidden = nxt
        rounds += 1


def random_regression(atlas=5,trials=300):
    rng=random.Random(291206);stats=Counter()
    graphs=[g for g in nx.graph_atlas_g() if 2<=len(g)<=atlas and nx.is_connected(g)]
    for _ in range(trials):
        n=rng.randrange(3,8);g=nx.Graph();g.add_nodes_from(range(n))
        for a,b in itertools.combinations(range(n),2):
            if rng.random()<.45:g.add_edge(a,b,weight=rng.choice([1,1,1,2,3]))
        if nx.is_connected(g):graphs.append(g)
    for g in graphs:
        n,v,es,delta,cap,tau,comps=A.graphdata(g)
        stats['graphs']+=1
        for k in range(2,min(n,5)+1):
            cheap=[s for s in range(v+1) if cap[s]<k];ch=set(cheap)
            atoms=[]
            for i,s in enumerate(cheap):
                for t in cheap[i+1:]:
                    if s&t!=s:continue
                    diff=t^s
                    if any(s|w in ch for w in A.subsets(diff) if w and w!=diff):continue
                    atoms.append((s,t,diff,tau(delta[diff]|(delta[s]&delta[t]))))
            qs=[q for q in range(v+1) if q.bit_count()==k]
            if len(qs)>8:qs=rng.sample(qs,8)
            for q in qs:
                if any(min((s&q).bit_count(),(q&~s).bit_count())>tau(delta[s]) for s in cheap):continue
                stats['admissible_q']+=1
                o=A.oracle(cheap,v,k,comps,q)
                ok,rounds,F,live=closure(cheap,v,k,comps,q)
                stats['max_rounds']=max(stats['max_rounds'],rounds)
                if o is not None:
                    assert ok and not any(o[s] for s in F)
                    stats['yes_q']+=1
                else:
                    stats['no_q']+=1
                    if ok:stats['no_q_fixpoint_survives']+=1
                if not ok:continue
                ds=[]
                for s,t,d,cov in atoms:
                    if d&q or cov<k:continue
                    a=(q&s).bit_count()
                    if not (a<=tau(delta[s]) and k-a<=tau(delta[t])):continue
                    stats['old_directional_danger']+=1
                    if any(not any(c&t and c&(v^s) for c in cs) for cs in live):
                        stats['pair_pruned']+=1
                        continue
                    ds.append(d);stats['new_danger']+=1
                z=next(z for z in sorted(A.subsets(v^q),key=int.bit_count) if all(z&d for d in ds))
                if o is not None:
                    for s,t,d,cov in atoms:
                        if not o[s] and o[t] and not d&q:assert d in ds
                    tr={}
                    for s in cheap:assert tr.setdefault(s&(q|z),o[s])==o[s]
    return dict(stats)


def obstruction(m):
    # L0,L1,R0,R1 connectors, branch 0 consists of m diamonds.
    g=nx.Graph();g.add_nodes_from(range(4));g.add_edges_from([(0,1),(2,3)])
    bags={0:{0,1,2,3}}; tree=nx.Graph();tree.add_node(0)
    branches=[]; diamonds=[]; cur=4; node=1
    for i in range(4):
        left=i//2;right=2+i//2;path=[];prev=left;prevnode=0
        if i==0:
            for _ in range(m):
                x,y,u,w=range(cur,cur+4);cur+=4
                g.add_edges_from([(prev,x),(x,u),(u,y),(x,w),(w,y)])
                path.append({x,y,u,w});diamonds.append({x,y,u,w});prev=y
                bags[node]={x,y};tree.add_edge(prevnode,node)
                bags[node+1]={u};bags[node+2]={w};tree.add_edges_from([(node,node+1),(node,node+2)])
                prevnode=node;node+=3
        else:
            for _ in range(3):
                x=cur;cur+=1;g.add_edge(prev,x);prev=x;path.append({x})
                bags[node]={x};tree.add_edge(prevnode,node);prevnode=node;node+=1
        g.add_edge(prev,right);branches.append(path)
    assert nx.is_biconnected(g) and max(dict(g.degree()).values())==3
    assert nx.is_tree(tree) and set.union(*bags.values())==set(g) and sum(map(len,bags.values()))==len(g)
    # Independent tree-cut upper certificate: every adhesion <=2, every
    # node bag plus interbranch edge count <=4.
    for a,b in tree.edges():
        t=tree.copy();t.remove_edge(a,b);s=set.union(*(bags[i] for i in nx.node_connected_component(t,a)))
        assert nx.cut_size(g,s)<=2
    for a in tree:
        t=tree.copy();t.remove_node(a);regions=[set.union(*(bags[i] for i in c)) for c in nx.connected_components(t)]
        lab={v:i for i,reg in enumerate(regions) for v in reg}
        crossing=sum(u in lab and v in lab and lab[u]!=lab[v] for u,v in g.edges())
        assert len(bags[a])+crossing<=4
    # Q is admissible by biconnectivity: a nontrivial cut of matching size
    # one must have a singleton shore. For all atoms keep Q off branch 0.
    q={0,1,2,3,next(iter(branches[1][-1]))}
    common=set([0,1])|set.union(*(path[0] for path in branches[1:]))
    s=set(common)
    for d in diamonds:
        t=s|d;assert not d&q and nx.cut_size(g,s)==nx.cut_size(g,t)==4
        for j in range(1,len(d)):
            for w in itertools.combinations(d,j):assert nx.cut_size(g,s|set(w))>=5
        cross=[(a,b) for a,b in g.edges() if (a in s,a in d)!=(b in s,b in d)]
        assert len(cross)==5 and len({v for e in cross for v in e})==10
        for shore in (s,t):
            cut=[(a,b) for a,b in g.edges() if (a in shore)!=(b in shore)]
            assert len({v for e in cut for v in e})==8
        assert len(q&s)==2
        s=t
    return {'diamonds':m,'vertices':len(g),'edges':g.number_of_edges(),'disjoint_dangerous_supports':m,'upper_bound_sn':4}


def main():
    p=argparse.ArgumentParser();p.add_argument('--atlas-max',type=int,default=5);p.add_argument('--random',type=int,default=300);a=p.parse_args()
    print(random_regression(a.atlas_max,a.random));print([obstruction(m) for m in (1,2,4,8,16,32)])
if __name__=='__main__':main()
