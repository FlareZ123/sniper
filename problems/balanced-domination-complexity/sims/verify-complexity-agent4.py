"""Finite diagnostics for the exact reduction in the accompanying manuscript."""
from collections import defaultdict
from itertools import product, combinations
import numpy as np
import networkx as nx
from scipy.optimize import milp, Bounds, LinearConstraint

def construct(n, clauses):
    rows = [[(i+1, 1), (i+1, 1), (0, -1), (n+i+1, -1)] for i in range(n)]
    rows += [[(i+1,1) for i in c] + [(0,-1)] for c in clauses]
    g=nx.Graph(); occ=defaultdict(list); roots=[]; equations=[]
    def root():
        u=('root',len(roots)); roots.append(u); g.add_node(u); return u
    def row(us):
        c=('row',len(equations)); equations.append(c); g.add_edges_from((c,u) for u in us)
    for terms in rows:
        us=[]
        for v,s in terms:
            u=root(); us.append(u); occ[v].append((u,s))
        row(us)
    for group in occ.values():
        for (u,s),(v,t) in zip(group,group[1:]):
            if s != t: row([u,v])
            else:
                h=root(); row([u,h]); row([h,v])
    special=occ[0][0][0]
    for u in roots:
        if u!=special: g.add_edge(u,('leaf',u))
        else:
            a=('special','a'); b=('special','b')
            g.add_edges_from([(u,a),(a,b),(a,('special','l1')),(b,('special','l2')),(b,('special','l3'))])
    return g

def truth(n,clauses):
    return any(all(sum(x[i] for i in c)==1 for c in clauses) for x in product((0,1),repeat=n))

def solve(g):
    A=nx.to_scipy_sparse_array(g,format='csc',dtype=float)
    from scipy.sparse import eye
    M=A+eye(len(g),format='csc')
    sol=milp(-np.ones(len(g)),integrality=np.ones(len(g)),bounds=Bounds(-1,1),constraints=LinearConstraint(M,0,0),options={'time_limit':30})
    assert sol.success,sol.message
    x=np.rint(sol.x).astype(int); assert np.all(M@x==0) and np.max(np.abs(x))<=1
    return x.sum()

if __name__=='__main__':
    count=0
    for n in (3,4):
        cs=list(combinations(range(n),3))
        for mask in range(1<<len(cs)):
            clauses=[c for i,c in enumerate(cs) if mask>>i&1]
            g=construct(n,clauses)
            assert nx.is_connected(g) and nx.is_bipartite(g) and max(dict(g.degree()).values())<=4
            assert solve(g)==2*truth(n,clauses)
            count+=1
    for clauses in [list(combinations(range(5),3)),[(0,1,2),(0,3,4)]]:
        g=construct(5,clauses)
        assert nx.is_connected(g) and nx.is_bipartite(g) and max(dict(g.degree()).values())<=4
        assert solve(g)==2*truth(5,clauses)
        count+=1
    print('MILP/Boolean enumeration agreement:',count,'instances')
