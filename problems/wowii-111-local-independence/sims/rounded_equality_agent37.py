#!/usr/bin/env python3
"""Independent diagnostic of Agent37 rounded WOWII 111 classification.
Python 3 + NetworkX; analytic proof does not depend on these tests.
"""
import random
from collections import Counter
from functools import lru_cache
from itertools import combinations
import networkx as nx


def invariants(G):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G)
    nb=[sum(1<<j for j in G[i]) for i in range(n)]
    @lru_cache(None)
    def alpha(mask):
        if not mask: return 0
        bit=mask&-mask; v=bit.bit_length()-1
        return max(alpha(mask^bit),1+alpha((mask^bit)&~nb[v]))
    a=alpha((1<<n)-1); r=sum(alpha(x) for x in nb)-n
    d=1+min(map(int.bit_count,nb))
    T=(1<<n)-1
    for i,x in enumerate(nb):
        if x.bit_count()+1==d: T&=x|(1<<i)
    return a,r,d,T.bit_count()


def incidences(cliques):
    count=Counter(v for C in cliques for v in C)
    return count, [C for C in cliques if not any(count[v]==1 for v in C)]


def category(G):
    n=len(G)
    if G.number_of_edges()==n*(n-1)//2: return 'complete'
    if n==4 and G.number_of_edges()==5: return 'diamond'
    if n==6 and sorted(dict(nx.complement(G).degree()).values())==[0,0,0,1,1,2]: return 'exception'
    blocks=[frozenset(C) for C in nx.biconnected_components(G)]
    if all(G.subgraph(C).number_of_edges()==len(C)*(len(C)-1)//2 for C in blocks):
        count,private_free=incidences(blocks)
        if not private_free: return 'minimal'
        if len(private_free)==2:
            B,C=private_free
            J=B&C
            if len(J)==1 and count[next(iter(J))]==2:
                sizes=sorted(len(A) for A in blocks if A not in private_free)
                if sizes:
                    d=len(B)+len(C)-1
                    if all(s==d+1 for s in sizes): return 'block-cut-min'
                    d-=1
                    if d>=2 and sizes[0]==d and all(s==d+1 for s in sizes[1:]):return 'block-private-min'
    # The canonical clique cover consists of distinct closed neighborhoods
    # of simplicial vertices. It is the only possible private-clique cover.
    Cs=set()
    for v in G:
        C=frozenset(G[v])|{v}
        if G.subgraph(C).number_of_edges()==len(C)*(len(C)-1)//2: Cs.add(C)
    covered={frozenset(e) for C in Cs for e in combinations(C,2)}
    count,private_free=incidences(Cs)
    sizes=sorted(map(len,Cs))
    if (len(Cs)>=2 and not private_free and len(covered)==G.number_of_edges()
        and len(count)==n and sum(sizes)==n+len(Cs)):
        d=sizes[0]
        if d>=2 and sizes[1]>=d+1 and all(s in (d+1,d+2) for s in sizes[1:]) and sizes.count(d+2)<=1:
            return 'unicyclic'
    return None


def check(G):
    n=len(G); a,r,d,u=invariants(G)
    tight=(r*(n-u)<=n*(a-1))
    cat=category(G)
    assert tight==(cat is not None),(n,a,r,d,u,cat,nx.to_graph6_bytes(G,header=False))
    if a>=2:
        k=n//a
        assert r*(n-u)>=(a-1)*(n-k)
        if r>=a+1 and tight: assert cat=='exception'
        if r==a and tight: assert cat in ('diamond','unicyclic','block-cut-min','block-private-min')
    return cat or 'strict'


def glue(G,shared,size):
    assert len(shared)<size
    C=list(shared)+list(range(len(G),len(G)+size-len(shared)))
    G.add_nodes_from(C);G.add_edges_from(combinations(C,2));return C


def special_block(x,y,extra,private_min):
    G=nx.Graph();G.add_node(0)
    B=glue(G,[0],x);C=glue(G,[0],y)
    d=x+y-1-int(private_min)
    ports=B[1:]+C[1:]
    for i,v in enumerate(ports):glue(G,[v],d if private_min and i==0 else d+1)
    for _ in range(extra):glue(G,[ports[0]],d+1)
    return G


def unicyclic(a,d,extra):
    sizes=[d]+[d+1]*(a-1);sizes[-1]+=extra
    G=nx.Graph();G.add_nodes_from([0,1]);G.add_edge(0,1)
    if a>=3:
        # Put the two largest cliques on the incidence 4-cycle.
        for s in sizes[-2:]:glue(G,[0,1],s)
        for s in sizes[:-2]:glue(G,[0],s)
    else:
        if d<3:return None
        for s in sizes:glue(G,[0,1],s)
    return G


def main():
    count=Counter(); samples=Counter()
    for G in nx.graph_atlas_g():
        if len(G) and nx.is_connected(G):count[check(G)]+=1;samples['atlas']+=1
    rng=random.Random(11137)
    for n in range(3,19):
        for p in (0.12,0.25,0.4,0.6,0.8,0.94):
            for _ in range(25):
                G=nx.gnp_random_graph(n,p,seed=rng.randrange(2**32))
                if nx.is_connected(G):count[check(G)]+=1;samples['random']+=1
    # Structured witnesses for both exceptional-block families and both
    # unicyclic size profiles; includes a 6-cycle and a 4-cycle incidence.
    for x in range(2,5):
        for y in range(2,5):
            for extra in range(3):
                for private in (False,True):
                    G=special_block(x,y,extra,private)
                    cat=check(G);assert cat==('block-private-min' if private else 'block-cut-min')
                    count[cat]+=1;samples['block']+=1
    for a in range(2,8):
        for d in range(2,6):
            for extra in (0,1):
                G=unicyclic(a,d,extra)
                if G is None:continue
                cat=check(G);assert cat=='unicyclic';count[cat]+=1;samples['unicyclic']+=1
    # Directly build the alternative incidence 6-cycle.
    G=nx.Graph();G.add_nodes_from(range(3))
    for edge,s in zip(((0,1),(1,2),(2,0)),(3,4,4)):glue(G,edge,s)
    assert check(G)=='unicyclic';count['unicyclic']+=1;samples['unicyclic']+=1
    print('PASS',dict(samples),dict(count))


if __name__=='__main__':main()
