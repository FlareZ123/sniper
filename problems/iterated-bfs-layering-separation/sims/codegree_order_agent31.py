"""Finite diagnostics of the weighted two-ball identities, not a rank proof."""
import networkx as nx
from itertools import combinations
from fractions import Fraction
from math import comb

counts = [0, 0, 0, 0]
for G in nx.graph_atlas_g():
    n, m = len(G), G.number_of_edges()
    if n < 2 or not nx.is_connected(G):
        continue
    A = {x:set(G[x]) for x in G}
    d = dict(G.degree())
    D = {x:sum(d[y] for y in A[x]) for x in G}
    c = {(x,y):len(A[x]&A[y]) for x in G for y in G if x!=y}
    mu = max(1,max(c.values()))
    W = {x:sum(c[x,y]*d[y] for y in G if x!=y) for x in G}
    assert sum(W.values()) == 2*sum(d[x]*d[y] for x,y in G.edges())-sum(z*z for z in d.values())
    assert sum(d[x]*W[x] for x in G) == sum(z*z for z in D.values())-sum(z**3 for z in d.values())
    avg = Fraction(2*m,n)
    assert Fraction(sum(d[x]*d[y] for x,y in G.edges()),m) >= avg**2
    for x in G:
        B = {x}|A[x]|set().union(*(A[y] for y in A[x]))
        assert W[x] <= mu*sum(d[y] for y in B)
        for s in (2,3):
            lhs = sum(comb(c[x,y],s) for y in G if x!=y)
            rhs = sum(len(set.intersection(*(A[z] for z in S)))-1 for S in combinations(A[x],s))
            assert lhs == rhs
        counts[1]+=1
    if nx.girth(G)>=6:
        for x,y in G.edges():
            Sx={z for z in G if c.get((x,z),0)>0}
            Sy={z for z in G if c.get((y,z),0)>0}
            assert not Sx&Sy
            counts[2]+=1
    counts[0]+=1
for x in range(1,51):
    for y in range(51):
        assert x**3*(x+4*y)<=(x+y)**4
        counts[3]+=1
print('PASS graphs, vertex roots, girth-six edge roots, scalar cases:',counts)
