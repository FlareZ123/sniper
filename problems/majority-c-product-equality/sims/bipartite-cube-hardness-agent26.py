#!/usr/bin/env python3
"""Regression for biclique packing, prism splitting, and cubic-cover gadgets."""
import importlib.util
from functools import lru_cache
from itertools import combinations
import random
from pathlib import Path
import networkx as nx
spec=importlib.util.spec_from_file_location('base',Path(__file__).with_name('degree-four-cubes-agent26.py'))
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)

def specials(G):
    A=base.masks(G);n=len(A);out=set()
    for vs in combinations(range(n),3):
        left=sum(1<<v for v in vs)
        common=A[vs[0]]&A[vs[1]]&A[vs[2]]&~left
        for k in (3,4):
            for other in combinations(base.bits(common),k):out.add(left|sum(1<<v for v in other))
    return sorted(out)

def exact_pack(G):
    H=nx.convert_node_labels_to_integers(G);A=base.masks(H);allv=(1<<len(A))-1;sp=specials(H)
    @lru_cache(None)
    def residual(s):
        if any(not (A[v]&s) for v in base.bits(s)):return -1000
        return len(nx.max_weight_matching(H.subgraph(list(base.bits(s))),maxcardinality=True))
    def f(i,used,c):
        if i==len(sp):return 4*c+residual(allv^used)
        best=f(i+1,used,c)
        if not used&sp[i]:best=max(best,f(i+1,used|sp[i],c+1))
        return best
    return f(0,0,0)

def exact_prism(G):
    A=base.masks(G);N=(1<<len(A))-1;sp=specials(G)
    opts=[[] for _ in A]
    for S in range(1,N+1):
        if base.connected(A,S) and min((A[v]&S).bit_count() for v in base.bits(S))>=2:
            opts[(S&-S).bit_length()-1].append(S)
    @lru_cache(None)
    def p(S):
        if not S:return 0
        return max((1+p(T^S) for T in opts[(S&-S).bit_length()-1] if T&S==T),default=-10000)
    def f(i,U,c):
        if i==len(sp):return 2*c+p(N^U)
        z=f(i+1,U,c)
        if not U&sp[i]:z=max(z,f(i+1,U|sp[i],c+1))
        return z
    return f(0,0,0)

def module_graph(F):
    H=nx.convert_node_labels_to_integers(F);es=list(H.edges());n=len(H)
    inc={v:sorted(i for i,e in enumerate(es) if v in e) for v in H}
    G=nx.Graph();mods=[];connectors=[]
    for v in H:
        for copy in range(2):
            a=6*(2*v+copy);mod=set(range(a,a+6));mods.append(mod)
            G.add_edges_from((a+i,a+3+j) for i in range(3) for j in range(3))
            for j,e in enumerate(inc[v]):G.add_edges_from([(a+j,12*n+2*e+1),(a+3+j,12*n+2*e)])
    connectors=[(12*n+2*i,12*n+2*i+1) for i in range(len(es))]
    return G,mods,connectors,es,inc

def gadget_test(F,exhaustive=True):
    G,mods,con,es,inc=module_graph(F);n=len(F);N=len(G)
    assert N==15*n and set(dict(G.degree()).values())=={4} and nx.is_bipartite(G) and nx.is_connected(G)
    assert not any(nx.triangles(G).values())
    G=nx.convert_node_labels_to_integers(G,label_attribute='orig')
    expected={frozenset(i for i,d in G.nodes(data=True) if d['orig'] in mod) for mod in mods}
    assert {frozenset(base.bits(s)) for s in specials(G)}==expected
    inv={d['orig']:i for i,d in G.nodes(data=True)}
    best=-1;count=0
    for mask in range(1<<(2*n)):
        if not exhaustive and mask.bit_count()>n:continue
        covered=all(any(mask>>(2*v+j)&1 for v in e for j in (0,1)) for e in es)
        if not covered:continue
        residual={inv[x] for i,mod in enumerate(mods) if mask>>i&1 for x in mod}
        residual|={inv[x] for pair in con for x in pair}
        matching=[];used=set()
        for e,(u,v) in enumerate(es):
            i=next(2*w+j for w in (u,v) for j in (0,1) if mask>>(2*w+j)&1)
            w=i//2;p=inc[w].index(e);a=6*i
            matching.extend([(inv[a+p],inv[con[e][1]]),(inv[a+3+p],inv[con[e][0]])])
            used.update([a+p,a+3+p])
        for i in range(2*n):
            if not (mask>>i&1):continue
            a=6*i;left=[x for x in range(a,a+3) if x not in used];right=[x for x in range(a+3,a+6) if x not in used]
            assert len(left)==len(right)
            matching.extend((inv[x],inv[y]) for x,y in zip(left,right))
        flat=[x for e in matching for x in e]
        assert len(flat)==len(set(flat)) and set(flat)==residual and all(G.has_edge(*e) for e in matching)
        best=max(best,4*(2*n-mask.bit_count())+len(matching));count+=1
    assert best==17*n//2+base.alpha(F)
    print('GADGET',n,N,count,best,flush=True)
    return count

def small_tests():
    roots=[]
    for n in (6,8,10):
        for seed in range(200):
            F=nx.random_regular_graph(3,n,seed=seed)
            if not nx.is_connected(F) or any(nx.triangles(F).values()):continue
            if not any(len(H)==n and nx.is_isomorphic(H,F) for H in roots):roots.append(F)
    for F in roots:
        G=nx.line_graph(F);a,b=base.partition_scores(G,(0,1));assert a==b
    print('PRISM PASS',len(roots),flush=True)
    gs=[nx.complete_bipartite_graph(4,4)]
    rng=random.Random(2602)
    for n in (10,12,14):
        d=n//2
        for _ in range(12):
            G=nx.Graph();G.add_nodes_from(range(n))
            G.add_edges_from((x,d+(x+j)%d) for x in range(d) for j in range(4))
            for i in range(100):
                e,f=rng.sample(list(G.edges()),2);a,b=e;c,z=f
                if a>=d:a,b=b,a
                if c>=d:c,z=z,c
                if a!=c and b!=z and not G.has_edge(a,z) and not G.has_edge(c,b):
                    G.remove_edges_from([(a,b),(c,z)]);G.add_edges_from([(a,z),(c,b)])
            if nx.is_connected(G) and not any(len(H)==n and nx.is_isomorphic(H,G) for H in gs):gs.append(G)
    for G in gs:
        c,a,b=base.partition_scores(G,(1,2,3));p=exact_pack(G)
        assert c==exact_prism(G),(len(G),c,exact_prism(G))
        assert (a,b)==(p,max(8,p)),(len(G),a,b,p)
    print('SMALL REGULAR PASS',len(gs),flush=True)

if __name__=='__main__':
    import sys
    choices=sys.argv[1:] or ['gadget','small']
    if 'gadget' in choices:
        total=sum(gadget_test(F) for F in [nx.complete_graph(4),nx.complete_bipartite_graph(3,3),nx.cubical_graph()])
        print('GADGET PASS',total,flush=True)
    if 'small' in choices:small_tests()
