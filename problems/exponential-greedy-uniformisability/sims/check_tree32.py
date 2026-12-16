#!/usr/bin/env python3
"""Exact diagnostics of the all-tree EGU/AEGU theorem; Python 3 + NetworkX 3.6.1.
Usage: python check_tree32.py [max_order=13]. No rate optimisation or sampling.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
import sys
import networkx as nx


def independent_sets(g):
    vs = list(g)
    yield frozenset()
    for k in range(1, len(vs)+1):
        for s in combinations(vs,k):
            if all(not g.has_edge(x,y) for x,y in combinations(s,2)):
                yield frozenset(s)


def maximal_sets(g):
    # Independent algorithm from the boundary-state and support-set formulas.
    return [frozenset(s) for s in nx.find_cliques(nx.complement(g))]


def rooted_counts(g,root,chosen_neighbor=None):
    """Literal enumeration of subsets dominating every vertex except possibly root."""
    a=b=c=d=0
    for s in independent_sets(g):
        undom={v for v in g if v not in s and not any(w in s for w in g[v])}
        if undom - {root}: continue
        if root in s: a+=1
        elif root in undom: c+=1
        else:
            b+=1
            if chosen_neighbor in s: d+=1
    return a,b,c,d


def support_order(g):
    order=[]; parent={}
    for root in sorted(g):
        if root in parent: continue
        parent[root]=None
        todo=[root]
        while todo:
            v=todo.pop(); order.append(v)
            for w in g[v]:
                if w not in parent:
                    parent[w]=v; todo.append(w)
    q={}
    for v in reversed(order):
        odds=Fraction(1)
        for w in g[v]:
            if parent[w]==v: odds*=q[w]
        q[v]=1/(1+odds)
    return order,parent,q


def fixed_order_probability(s,order,parent,q):
    p=Fraction(1)
    for v in order:
        if v in s: p*=1-q[v]
        elif parent[v] not in s: p*=q[v]
    return p


def main(max_order):
    counts=Counter()
    for n in range(1,max_order+1):
        by_n=Counter()
        for g in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            counts['trees']+=1
            ms=maximal_sets(g); N=len(ms)
            if n<=2:
                assert N==n; by_n['positive']+=1; continue
            leaves={v for v in g if g.degree(v)==1}
            supports={next(iter(g[v])) for v in leaves}
            U=set(g)-leaves-supports
            edges=[(x,y) for x,y in g.edges() if x in U and y in U]
            # Independently check all signed covariance pairs in the target.
            sizes={v:sum(v in s for s in ms) for v in g}
            distances=dict(nx.all_pairs_shortest_path_length(g))
            wrong=False
            for u,v in combinations(g,2):
                d=N*sum(u in s and v in s for s in ms)-sizes[u]*sizes[v]
                wrong |= d*(-1)**distances[u][v] < 0
                counts['pair_signs']+=1
            assert wrong==bool(edges)
            if edges:
                by_n['negative']+=1
                for x,y in edges+[(y,x) for x,y in edges]:
                    if sum(v in U for v in g[x])!=1: continue
                    h=g.copy(); h.remove_edge(x,y)
                    gx=h.subgraph(nx.node_connected_component(h,x))
                    gy=h.subgraph(nx.node_connected_component(h,y))
                    for u in g[x]:
                        if u==y:continue
                        for v in g[y]:
                            if v==x:continue
                            a,b,c,d=rooted_counts(gx,x,u)
                            A,B,C,D=rooted_counts(gy,y,v)
                            assert a==c and a*C*d*D>0
                            assert N==a*(B+C)+(b+c)*A+b*B
                            assert sizes[u]==d*(A+B) and sizes[v]==D*(a+b)
                            assert sum(u in s and v in s for s in ms)==d*D
                            assert N*d*D-sizes[u]*sizes[v]==a*C*d*D
                            counts['exact_cut_determinants']+=1
            else:
                by_n['positive']+=1
                H=g.subgraph(supports)
                ss=list(independent_sets(H)); assert len(ss)==N
                order,parent,q=support_order(H)
                target=set(ms)
                for s in ss:
                    extension=s|{v for v in leaves if next(iter(g[v])) not in s}|{v for v in U if not any(w in s for w in g[v])}
                    assert extension in target
                    target.remove(extension)
                    assert fixed_order_probability(s,order,parent,q)==Fraction(1,N)
                    counts['exact_design_sets']+=1
                assert not target
                if U:
                    for x in U:
                        for u,v in combinations(g[x],2):
                            assert u in supports and v in supports
                            assert N*sum(u in s and v in s for s in ms)==sizes[u]*sizes[v]
                            counts['zero_exactness_pairs']+=1
        print(n,dict(by_n),flush=True)
    print('PASS',dict(counts),flush=True)

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 13)
