#!/usr/bin/env python3
"""Anchor mincut preprocessing and additive approximation diagnostics."""
from itertools import combinations
from collections import Counter
import random, json
import networkx as nx
from clique_majority_agent51 import bits, comps, subsets, minority_sets, decide


def trace_forbidden(adj,C,k):
    W=comps(adj,((1<<len(adj))-1)^C)
    out=set()
    for Q in minority_sets(C,k):
        q=Q.bit_count(); c=C.bit_count()
        base=q*(c-q); tabs=[]
        for w in W:
            vals={z:sum((adj[i]&(w^z)).bit_count()+(adj[i]&(C^Q)).bit_count()
                        for i in bits(z))+sum((adj[i]&Q).bit_count() for i in bits(w^z))
                  for z in subsets(w)}
            v={x:min(cost for z,cost in vals.items() if not x&~z)
               for x in subsets(w)}
            base+=v[0]; tabs.append(v)
        for vals in tabs:
            out.update(x for x,v in vals.items() if x and base+v-vals[0]<k)
    return out


def anchor_forbidden(adj,C,k):
    n=len(adj); c=C.bit_count()
    q=max(i for i in range(c//2+1) if i*(c-i)<k)
    assert 2*q+1<=c
    U=list(bits(C))[:2*q+1]
    anchors=list(combinations(U,q+1))
    g=nx.Graph(); g.add_nodes_from(range(n+2))
    for i in range(n):
        for j in bits(adj[i]):
            if i<j: g.add_edge(i,j,capacity=1)
    W=comps(adj,((1<<n)-1)^C)
    forbidden=set(); num=0
    for w in W:
        for x in subsets(w):
            if not x: continue
            source=[(n,i,k) for i in bits(x)]
            g.add_weighted_edges_from(source,weight='capacity')
            for A in anchors:
                sink=[(i,n+1,k) for i in A]
                g.add_weighted_edges_from(sink,weight='capacity')
                val=nx.minimum_cut_value(g,n,n+1,capacity='capacity')
                num+=1
                g.remove_edges_from((i,j) for i,j,_ in sink)
                if val<k:
                    forbidden.add(x); break
            g.remove_edges_from((i,j) for i,j,_ in source)
    return forbidden,num


def h0(adj,C,forbidden):
    W=comps(adj,((1<<len(adj))-1)^C)
    return C.bit_count()+sum(min(z.bit_count() for z in subsets(w)
           if all(x in forbidden for x in comps(adj,w^z))) for w in W)


def random_graph(rng,c,b):
    adj=[0]*c
    def edge(i,j): adj[i]|=1<<j; adj[j]|=1<<i
    for i,j in combinations(range(c),2): edge(i,j)
    for _ in range(rng.randint(3,10)):
        w=rng.randint(1,b); p=len(adj); adj.extend([0]*w)
        for i in range(p+1,p+w): edge(i,rng.randrange(p,i))
        for i,j in combinations(range(p,p+w),2):
            if rng.random()<.3: edge(i,j)
        for i in range(p,p+w):
            for j in range(c):
                if rng.random()<rng.choice([.08,.2,.4,.7]): edge(i,j)
        if not any(adj[i]&((1<<c)-1) for i in range(p,p+w)):
            edge(p,rng.randrange(c))
    return adj,(1<<c)-1


def run():
    rng=random.Random(5102026); stats=Counter()
    # Include c >= (b+1)^2, and modest c where q still has strict majority
    # anchors. Direct exhaustive trace table provides independent comparison.
    for i in range(90):
        b=rng.randint(1,3)
        c=rng.randint(max(3,(b+1)**2),max(6,(b+1)**2+2)) if i%2 else rng.randint(max(3,2*b+1),max(5,2*b+4))
        adj,C=random_graph(rng,c,b)
        k=rng.randint(c,min(c*b,len(adj)))
        q=max(t for t in range(c//2+1) if t*(c-t)<k)
        if 2*q+1>c: continue
        F,flows=anchor_forbidden(adj,C,k)
        G=trace_forbidden(adj,C,k)
        assert F==G,(c,b,k,F^G)
        H=h0(adj,C,F)
        actual=decide(adj,C,k)
        if H<k: assert not actual
        if H-q>=k: assert actual
        stats['anchor_cases']+=1; stats['anchor_flows']+=flows
        stats['forbidden_subsets']+=len(F)
        stats['qmax_max']=max(stats['qmax_max'],q)
    # For modest cores, compute the exact value and the h0 envelope for all
    # thresholds to validate the additive bound independently of flow code.
    for i in range(100):
        b=rng.randint(1,3); c=rng.randint(max(3,2*b),max(5,2*b+3))
        adj,C=random_graph(rng,c,b)
        top=c-1; actual=c-1; radius=0
        for k in range(c,min(c*b,len(adj))+1):
            F=trace_forbidden(adj,C,k); H=h0(adj,C,F)
            if H>=k:
                top=k; radius=max(q for q in range(c//2+1) if q*(c-q)<k)
            if decide(adj,C,k): actual=k
            stats['envelope_thresholds']+=1
        assert max(c-1,top-radius)<=actual<=top
        stats['envelope_graphs']+=1
    print(json.dumps(stats,sort_keys=True))

if __name__=='__main__': run()
