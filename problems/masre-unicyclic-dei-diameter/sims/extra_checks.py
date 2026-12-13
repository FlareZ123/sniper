"""Supplementary arbitrary-weight and infeasibility tests."""
import networkx as nx,random
from solve import solve,edges,put
from fractions import Fraction as Q
from itertools import product
rng=random.Random(3107); invalid=0; arbitrary=0
for n in range(3,9):
    ref={}; seen=set()
    phi={(d,e):Q(rng.randrange(-10,11),rng.randrange(1,8))
         for d in range(1,n) for e in range(1,n)}
    for T in nx.nonisomorphic_trees(n):
        for u,v in list(nx.non_edges(T)):
            T.add_edge(u,v);deg=dict(T.degree());ecc=nx.eccentricity(T)
            D=max(ecc.values());g=len(nx.cycle_basis(T)[0]);Delta=max(deg.values())
            key=(D,g,Delta);seen.add(key)
            val=sum(phi[deg[w],ecc[w]] for w in T);put(ref,key,val,val)
            T.remove_edge(u,v)
    for D,g,Delta in product(range(1,n),range(3,n+1),range(2,n)):
        if (D,g,Delta) not in seen:
            assert solve(n,D,-1,1,g,Delta) is None,(n,D,g,Delta)
            invalid+=1
        else:
            z=solve(n,D,0,0,g,Delta,witness=True,phi=phi)
            assert (z.lo,z.hi)==ref[D,g,Delta];arbitrary+=1
            for val,w in [(z.lo,z.lw),(z.hi,z.hw)]:
                G=nx.Graph(edges(w));deg=dict(G.degree());ecc=nx.eccentricity(G)
                assert sum(phi[deg[v],ecc[v]] for v in G)==val
print('PASS',invalid,'infeasible tuples;',arbitrary,'arbitrary rational-cost tuples')
