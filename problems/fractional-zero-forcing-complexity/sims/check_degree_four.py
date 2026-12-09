"""Finite diagnostics for the Critic degree-four fort reductions (not a proof).
Run with Python 3 and scipy >= 1.9; MILP is a numerical diagnostic.
"""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations, product
from math import lcm
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint, linprog
from scipy.sparse import lil_matrix


def make_graph(n, edges, copies=1):
    adj, weights, baseline, stops = [], [], [], []
    def vertex(w=0):
        adj.append(set()); weights.append(Fraction(w)); return len(adj)-1
    def edge(u,v):
        assert u!=v and v not in adj[u]; adj[u].add(v); adj[v].add(u)
    def leaf(c):
        v=vertex(Fraction(1,2)); edge(c,v); return v
    def protected(vs):
        c=vertex()
        for v in vs: edge(c,v)
        baseline.append({leaf(c),leaf(c)}); return c
    def ordinary(vs):
        cs=[vertex(),vertex()]
        for c in cs:
            for v in vs: edge(c,v)
        baseline.append(set(cs)|{leaf(c) for c in cs})
    independent=[tuple(v for v in range(n) if mask>>v&1) for mask in range(1<<n)
                 if not any(mask>>u&1 and mask>>v&1 for u,v in edges)]
    arr=np.array([[int(v in I) for v in range(n)] for I in independent])
    lp=linprog(-np.ones(n),A_ub=arr,b_ub=np.ones(len(arr)),bounds=(0,None),method='highs')
    assert lp.success
    y=[Fraction(float(x)).limit_denominator(10000) for x in lp.x]
    chi=sum(y); assert all(sum(y[v] for v in I)<=1 for I in independent) and chi>=2
    prev=None
    for _ in range(copies):
        checks=[(2*i,2*i+1) for i in range(n+2)]; gates=[]; nextvar=2*(n+2)
        def gate(s,a,b):
            nonlocal nextvar
            x,y0=nextvar,nextvar+1; nextvar+=2
            checks.extend([(a,a+1,x),(b,b+1,y0),(s,x,y0)])
            gates.append((s,a,b,x,y0))
        for v in range(n): gate(2*v,2*n,2*n+2)
        for u,v in edges:
            for j in range(2): gate(2*(n+j),2*u,2*v)
        dummy=nextvar; checks.append((dummy,0,1)); clones=defaultdict(list)
        for ch in checks:
            ids=[]
            for v in ch:
                c=vertex(); clones[v].append(c); ids.append(c)
            ordinary(ids)
        for v,cs in clones.items():
            if len(cs)>1:
                for i,c in enumerate(cs): protected((c,cs[(i+1)%len(cs)]))
        ports=[protected(clones[dummy]),protected(clones[dummy])]
        if prev is not None: protected((prev,ports[0]))
        prev=ports[1]
        for v in range(n): weights[clones[2*v][0]]=y[v]/(chi-1)
        for I in independent:
            W=set(range(n))-set(I)
            for act in (1,2,3):
                selected={2*v+b for v in W for b in (0,1)}
                selected|={2*(n+j)+b for j in range(2) if act>>j&1 for b in (0,1)}
                for s,a,b,x,z in gates:
                    if s in selected and a in selected: selected.add(x)
                    if s in selected and b in selected: selected.add(z)
                stops.append({c for v in selected for c in clones[v]})
    return adj,weights,baseline,stops,chi


def verify_structure(adj):
    assert max(map(len,adj))<=4
    color={0:0}; q=deque([0])
    while q:
        v=q.popleft()
        for u in adj[v]:
            if u not in color: color[u]=1-color[v]; q.append(u)
            assert color[u]!=color[v]
    assert len(color)==len(adj)


def fort(adj,F): return bool(F) and all(v in F or len(N&F)!=1 for v,N in enumerate(adj))


def min_weight_fort(adj, weights):
    n=len(adj); den=lcm(*(x.denominator for x in weights)); w=[int(x*den) for x in weights]
    rows=1+sum(map(len,adj)); A=lil_matrix((rows,n)); A[0,:]=1; r=1
    for v,N in enumerate(adj):
        for u in N:
            A[r,u]=-1; A[r,v]=1
            for x in N-{u}: A[r,x]=1
            r+=1
    low=np.zeros(rows); low[0]=1
    sol=milp(w,integrality=np.ones(n),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),low,np.inf),options={'mip_rel_gap':0.0,'time_limit':30})
    assert sol.success, sol.message
    F={i for i,x in enumerate(sol.x) if x>0.5}; assert fort(adj,F)
    assert abs(sol.fun-sum(w[v] for v in F))<1e-6
    return sum(weights[v] for v in F)


def min_fort_graph(n,edges):
    A=2*n+len(edges); L=2*(A+n+1); adj=[set() for _ in range(n+A)]
    def add(): adj.append(set()); return len(adj)-1
    def edge(u,v): adj[u].add(v); adj[v].add(u)
    checks=[(n+i,n+i+1) for i in range(A-1)]
    checks += [(v,n+2*v,n+2*v+1) for v in range(n)]
    checks += [(n+2*n+j,u,v) for j,(u,v) in enumerate(edges)]
    for C in checks:
        c=add()
        for v in C: edge(c,v)
        for _ in range(L): d=add(); edge(c,d); c=d
    return adj,A


def main():
    structs=forts=0
    for n in range(2,5):
        pairs=list(combinations(range(n),2))
        for mask in range(1,1<<len(pairs)):
            edges=[e for i,e in enumerate(pairs) if mask>>i&1]
            adj,w,base,stops,chi=make_graph(n,edges)
            verify_structure(adj); structs+=1
            union=set()
            for F in base:
                assert fort(adj,F) and not union&F and sum(w[v] for v in F)==1
                union|=F; forts+=1
            for F in stops:
                assert fort(adj,F) and not union&F and sum(w[v] for v in F)>=1; forts+=1
            assert sum(w)==len(base)+chi/(chi-1)
    print('structural graphs',structs,'explicit forts',forts,flush=True)
    for n,es,c in [(2,[(0,1)],1),(2,[(0,1)],2),(3,list(combinations(range(3),2)),1),(5,[(i,(i+1)%5) for i in range(5)],1),(4,[(0,1),(2,3)],2)]:
        adj,w,base,stops,chi=make_graph(n,es,c); verify_structure(adj)
        assert all(fort(adj,F) for F in base+stops)
        assert sum(w)==len(base)+c*chi/(chi-1)
        assert min_weight_fort(adj,w)==1
        print('weighted MILP',n,len(es),c,len(adj),sum(w),flush=True)
    for n,es in [(2,[(0,1)]),(3,list(combinations(range(3),2))),(4,[(0,1),(2,3)])]:
        adj,A=min_fort_graph(n,es); verify_structure(adj)
        tau=min(sum((mask>>v)&1 for v in range(n)) for mask in range(1<<n) if all(mask>>u&1 or mask>>v&1 for u,v in es))
        assert min_weight_fort(adj,[Fraction(1)]*len(adj))==A+tau
        print('cardinality MILP',n,len(es),len(adj),A+tau,flush=True)
    print('PASS')

if __name__=='__main__': main()
