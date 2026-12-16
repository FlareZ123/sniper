#!/usr/bin/env python3
"""All-degree exact integer Smith scaling on bipartite rims.
Literal monic presentation on small graphs, independently of the colored
potential; larger examples use the exact triangular a,b basis from the
first Lean certificate. No localization, row normalization or modular
rank proxies. Run from the repository sims directory.
"""
import argparse
import itertools as it
import random
from collections import defaultdict, Counter
import networkx as nx
import check_cone_four_odd_agent78 as c
from check_cone_four_integral_agent78 import m_ranks

c.normalize = lambda row: row
c.odd = lambda factors: factors


def translated(G):
    n = len(G)
    bs, rs = defaultdict(list), defaultdict(list)
    for h in range(4):
        for s in it.product(range(3), repeat=n):
            bs[h+sum(s)].append((h,s))
    rels = [((0,1,2,1),(0,2,1,1),(3,0,0,-4)),
            ((0,2,2,1),(2,1,1,-2),(3,1,0,-4),(3,0,1,-4)),
            ((3,1,1,4),(3,2,0,4),(3,0,2,4))]
    for i,j in G.edges():
        rem = [v for v in range(n) if v not in (i,j)]
        for ext in it.product(range(3), repeat=n-2):
            base = [0]*n
            for v,k in zip(rem,ext):
                base[v] = k
            for h in range(4):
                for terms in rels:
                    row={}
                    for d,k,l,v in terms:
                        if h+d>=4:
                            continue
                        s=base[:]
                        s[i],s[j]=k,l
                        row[h+d,tuple(s)] = v
                    if row:
                        key=next(iter(row))
                        rs[key[0]+sum(key[1])].append(row)
    return bs,rs


def compare(G, direct=False):
    G=nx.convert_node_labels_to_integers(G)
    assert nx.is_bipartite(G)
    rb,rr=(c.cone_four if direct else translated)(G)
    tb,tr=c.cubic_quotient(G)
    mr=m_ranks(G)
    for d in sorted(rb):
        rank, actual=c.smith_profile(rb[d],rr[d])
        rank3,torsion3=c.smith_profile(tb[d-3],tr[d-3])
        extra=mr[d-3]-rank3-sum(torsion3.values())
        expected=Counter({4*k:v for k,v in torsion3.items()})
        assert extra>=0
        if extra:
            expected[4]=extra
        assert actual==expected, (G.edges(),d,actual,expected)
        assert rank-rank3==sum(mr[d-h] for h in range(3)),(G.edges(),d,rank,rank3)
    return len(rb)


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--atlas-max',type=int,default=6)
    p.add_argument('--cycle-max',type=int,default=8)
    p.add_argument('--random',type=int,default=3)
    args=p.parse_args()
    counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>args.atlas_max or not nx.is_bipartite(G):
            continue
        label='direct' if len(G)<=5 else 'translated'
        counts[label+' graphs']+=1
        counts[label+' grades']+=compare(G,direct=len(G)<=5)
    print('atlas PASS',dict(counts),flush=True)
    for n in range(4,args.cycle_max+1,2):
        print('cycle PASS',n,compare(nx.cycle_graph(n)),flush=True)
    rng=random.Random(78)
    for k in range(args.random):
        G=nx.Graph();G.add_nodes_from(range(7))
        G.add_edges_from((u,v) for u in range(3) for v in range(3,7) if rng.random()<.5)
        print('random PASS',k,len(G.edges()),compare(G),flush=True)
