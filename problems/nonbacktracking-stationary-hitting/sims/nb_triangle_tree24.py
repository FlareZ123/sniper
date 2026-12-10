#!/usr/bin/env python3
"""Exact diagnostics for A24's triangle-capped-tree logarithmic theorem.

The analytic proof does not depend on these tests. Requires networkx for
unlabeled skeleton generation and the existing nb_cactus_critic.py for the
independent exact directed-arc replay; all arithmetic of the checks is exact.
"""
from fractions import Fraction as Q
from random import Random
import networkx as nx
from nb_cactus_critic import direct_gaps


def data(tree, lengths):
    edges = [tuple(sorted(e)) for e in tree.edges]
    leaves = {v for v in tree if tree.degree(v) == 1}
    m = sum(lengths.values()) + 3*len(leaves)
    return edges, leaves, m


def side(tree, lengths, a, b, leaves):
    """Mass in the b-side after deleting the entire a--b skeleton edge."""
    stack = [(b, a)]
    out = set()
    mass = 0
    while stack:
        v, prev = stack.pop()
        out.add(v)
        mass += 3*(v in leaves)
        for u in tree[v]:
            if u != prev:
                mass += lengths[tuple(sorted((u, v)))]
                stack.append((u, v))
    return mass, out


def distance_num(tree, lengths):
    edges, leaves, m = data(tree, lengths)
    f = lambda t: 2*t*(m-t)
    value = 0
    for u, v in edges:
        a, _ = side(tree, lengths, u, v, leaves)
        l = lengths[(u, v)]
        value += (f(a)+f(a+l))//2 + sum(f(a+j) for j in range(1,l))
    return value, m


def loss(tree, lengths):
    _, leaves, m = data(tree, lengths)
    k = len(leaves)
    P = sum(Q((tree.degree(v)-2)*(tree.degree(v)-3),6*tree.degree(v))
            for v in tree if v not in leaves)
    value, _ = distance_num(tree,lengths)
    B = Q(value,m*m)-Q(3*k,m)+Q(9*k,m*m)
    return Q(2*k,3)+Q(1,3)+P+B+Q(6*k,m)-Q(55*k,4*m*m)


def expand(tree, lengths):
    edges, leaves, _ = data(tree,lengths)
    adj = [[] for _ in tree]
    tri = []
    def vertex():
        adj.append([])
        return len(adj)-1
    def edge(a,b):
        adj[a].append(b); adj[b].append(a)
    for u,v in edges:
        prev=u
        for _ in range(lengths[(u,v)]-1):
            z=vertex();edge(prev,z);prev=z
        edge(prev,v)
    for a in leaves:
        b,c=vertex(),vertex()
        edge(a,b);edge(b,c);edge(c,a);tri.append((a,b,c))
    return adj,tri


def local_bridge_B(adj, tri):
    m=sum(map(len,adj))//2
    caps={v for t in tri for v in t}
    B=Q(0)
    for v in range(len(adj)):
        if v in caps: continue
        masses=[]
        for u in adj[v]:
            seen={u,v};stack=[u];d=0
            while stack:
                x=stack.pop();d+=len(adj[x])
                for y in adj[x]:
                    if y not in seen:seen.add(y);stack.append(y)
            masses.append(Q(d+1,2*m))
        assert sum(masses)==1
        B+=1-sum(a*a for a in masses)
    return B


def main():
    rng=Random(2412)
    graphs=moves=0
    for s in range(4,11):
        for tree in nx.nonisomorphic_trees(s):
            if any(d==2 for _,d in tree.degree):continue
            edges=[tuple(sorted(e)) for e in tree.edges]
            for _ in range(10):
                lengths={e:rng.randint(1,6) for e in edges}
                _,leaves,m=data(tree,lengths);k=len(leaves)
                original=loss(tree,lengths)
                adj,tri=expand(tree,lengths)
                value,_=distance_num(tree,lengths)
                assert local_bridge_B(adj,tri)==Q(value,m*m)-Q(3*k,m)+Q(9*k,m*m)
                graphs+=1
                for u,v in edges:
                    if u in leaves or v in leaves or lengths[(u,v)]==1:continue
                    a,subset=side(tree,lengths,u,v,leaves)
                    if 2*a>m-lengths[(u,v)]:
                        a,subset=side(tree,lengths,v,u,leaves)
                    for leaf in subset & leaves:
                        arm=tuple(sorted((leaf,next(iter(tree[leaf])))))
                        changed=lengths.copy();changed[(u,v)]-=1;changed[arm]+=1
                        assert loss(tree,changed)<original,(tree.edges,lengths,(u,v),arm)
                        moves+=1
    print(f"{graphs} exact metric identities; {moves} strict relocation inequalities PASS")
    cases=[(nx.star_graph(3),{}),
           (nx.Graph([(0,1),(0,2),(0,3),(1,4),(1,5)]),{(0,1):2}),
           (nx.star_graph(4),{(0,1):2,(0,2):3})]
    for tree,overrides in cases:
        lengths={tuple(sorted(e)):overrides.get(tuple(sorted(e)),1) for e in tree.edges}
        adj,tri=expand(tree,lengths)
        actual=Q(len(adj),2)-sum(direct_gaps(adj))
        assert actual==loss(tree,lengths)
        print(f"independent directed-arc n={len(adj)} deficit={actual} PASS")

if __name__=='__main__':
    main()
