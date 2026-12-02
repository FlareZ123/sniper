#!/usr/bin/env python3
"""Finite diagnostics for the maximal planar SZF theorem.
Enumerate triangulations by the connected diagonal-flip graph (Wagner).
All mathematical claims in the proof are analytic; census is a cross-check.
"""
import sys
from itertools import combinations
from collections import defaultdict,deque,Counter
import networkx as nx
from cubic_planar_saturation_agent34 import edge, faces, dual, realizes, iso_insert


def induced_cycles(g):
    n=len(g)
    adj=[sum(1<<j for j in g[i]) for i in range(n)]
    for mask in range(1,1<<n):
        if mask.bit_count()<3: continue
        bits=[i for i in range(n) if mask>>i&1]
        if not all((adj[i]&mask).bit_count()==2 for i in bits): continue
        reached=1<<bits[0]; old=0
        while reached!=old:
            old=reached
            for i in bits:
                if old>>i&1: reached|=adj[i]&mask
        if reached==mask:
            yield frozenset(edge(i,j) for i in bits for j in g[i] if j>i and mask>>j&1)


def neighbors(g):
    fs=faces(g)
    opp=defaultdict(list)
    for f in fs:
        for i in range(3):
            opp[edge(f[(i+1)%3],f[(i+2)%3])].append(f[i])
    for (a,b),c in opp.items():
        assert len(c)==2
        u,v=c
        if not g.has_edge(u,v):
            h=g.copy(); h.remove_edge(a,b); h.add_edge(u,v)
            yield h


def stack_start(n):
    g=nx.complete_graph(4)
    for v in range(4,n): g.add_edges_from([(v,0),(v,1),(v,v-1)])
    return g


def enumerate_n(n):
    g=stack_start(n); b=defaultdict(list); q=deque([g]); iso_insert(b,g)
    while q:
        g=q.popleft(); yield g
        for h in neighbors(g):
            key=nx.weisfeiler_lehman_graph_hash(h,iterations=4)
            if not any(nx.is_isomorphic(h,x) for x in b[key]):
                b[key].append(h); q.append(h)


def cut_colorable(g, cycles):
    es=sorted(edge(*e) for e in g.edges())
    eid={e:i for i,e in enumerate(es)}
    cms=[sum(1<<eid[e] for e in c) for c in cycles]
    for mask in range(1,1<<(len(g)-1)):
        cm=sum(1<<i for i,(u,v) in enumerate(es) if ((mask>>u)^(mask>>v))&1)
        if all((cm&c).bit_count()==2 for c in cms):
            a={i for i in g if mask>>i&1}; b=set(g)-a
            assert nx.is_tree(g.subgraph(a)) and nx.is_tree(g.subgraph(b))
            return True
    return False


def analyze(g):
    h,emap=dual(g)
    cs=list(induced_cycles(g))
    cc=cut_colorable(g,cs)
    chordal=nx.is_chordal(g)
    assert cc==chordal,(sorted(g.edges()),cc,chordal)
    bs=[frozenset(emap[e] for e in c) for c in cs]
    result=realizes(h,bs)
    assert result==(len(g)<=5),(sorted(g.edges()),result)
    return chordal,result

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 4
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 10
    tot=stacked=positive=0
    for n in range(lo,hi+1):
        ct=Counter()
        for g in enumerate_n(n):
            chordal,result=analyze(g)
            ct['all']+=1; ct['stacked']+=chordal; ct['realizable']+=result
        tot+=ct['all']; stacked+=ct['stacked']; positive+=ct['realizable']
        print(n,dict(ct),flush=True)
    print('PASS:',tot,'triangulations;',stacked,'cut-colorable/chordal;',positive,'SZF-realizable')
