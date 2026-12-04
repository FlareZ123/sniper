"""Finite diagnostics for the mixed R/S four-port reduction.
The manuscript proves the unbounded context equivalence.
"""
from itertools import product, combinations
from random import Random
import networkx as nx
from three_pole_switch_agent24 import chain, join, exact_directed

rng=Random(2401550)


def pivot_check(word):
    g,cells=chain(word,[rng.randrange(2) for _ in range(len(word)-1)])
    corners=set(cells[0][1]+cells[-1][2]);nodes=set(g);count=0
    for j in range(1,len(cells)-1):
        if cells[j][0]!='S':continue
        pivot=set(cells[j][1]+cells[j][2]);
        for h in range(4):
            for d in combinations(g,h):
                d=set(d);cs=list(nx.connected_components(g.subgraph(nodes-d)))
                assert any(c&pivot and len(c&corners)>=4-h for c in cs),(word,j,d,cs)
                count+=1
    return count


def cut_check(word):
    g,cells=chain(word,[rng.randrange(2) for _ in range(len(word)-1)])
    corners=set(cells[0][1]+cells[-1][2]);allv=set(g);edges=list(g.edges());expected={}
    def add(s,b):
        s=frozenset(s if 0 in s else allv-s)
        if s and len(s)<len(allv):
            assert s not in expected or expected[s]==b
            expected[s]=b
    for v in g:add({v},g.degree(v))
    for v in corners:
        for u in g[v]:
            if u not in corners:add({u,v},3)
    prefix=set()
    for i,(typ,l,r) in enumerate(cells):
        if typ=='R':
            if 0<i<len(cells)-1:
                for v in l:add(prefix|{v},3)
        else:
            if i>0:
                for v in l:add(prefix|{v},3)
            if i<len(cells)-1:
                for v in r:add(prefix|set(l)|{v},3)
        prefix|=set(l+r)
        if i<len(cells)-1:add(prefix,2)
    # every cut <=3 comes from deleting at most three edges and partitioning the components
    found={}
    for h in range(1,4):
        for removed in combinations(edges,h):
            q=g.copy();q.remove_edges_from(removed);cs=list(nx.connected_components(q))
            if len(cs)==1:continue
            cs.sort(key=lambda c:0 not in c)
            for bits in range(1<<(len(cs)-1)):
                s=set(cs[0]);
                for i,c in enumerate(cs[1:]):
                    if bits>>i&1:s|=c
                if s==allv:continue
                b=sum((u in s)!=(v in s) for u,v in edges)
                if b<=3:found[frozenset(s)]=b
    assert found==expected,(word,[(s,b) for s,b in found.items() if s not in expected],[(s,b) for s,b in expected.items() if s not in found])
    return len(found)


def contextual_pairs():
    out=[]
    for i in range(8):
        k=5+i%2;a=nx.MultiGraph();a.add_nodes_from(range(k));a.add_edges_from((u,(u+1)%k) for u in range(k))
        for u,v in combinations(range(k),2):
            for _ in range(k if i%4==0 else int(rng.random()<.25)):a.add_edge(u,v)
        anchors=rng.sample(range(k),4) if i%3 else [0,0,1,2]
        # One retained end cell at each end suffices for these pairs: its
        # neighboring old and new middle cell are rungs and only used for
        # diagnostic purposes. Full theorem retains two end cells.
        mid=('RSR','RSSR','RSRR','RRSR')[i%4]
        old,oc=chain('R'+mid+'R');new,nc=chain('RRSRR')
        g,s=join(old,list(oc[0][1]+oc[-1][2]),a,anchors);h,t=join(new,list(nc[0][1]+nc[-1][2]),a,anchors)
        x=exact_directed(g,s,k);y=exact_directed(h,t,k)
        assert x==y,(i,k,mid,x,y)
        out.append(x)
    return len(out),sum(out),len(out)-sum(out)


def main():
    tests=words=cuts=0
    for n in range(3,7):
        for row in product('RS',repeat=n):
            if 'S' not in row[1:-1]:continue
            words+=1;tests+=pivot_check(''.join(row))
    for n in range(4,7):
        for row in product('RS',repeat=n):cuts+=cut_check(''.join(row))
    print('PASS: words, deletion-pivot checks, local cuts:',words,tests,cuts,flush=True)
    print('PASS: exact contextual pairs, YES, NO:',*contextual_pairs(),flush=True)

if __name__=='__main__':main()
