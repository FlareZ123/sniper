#!/usr/bin/env python3
"""Realize closed PB skeleton and test marked mixed-state repairs / domination."""
from itertools import product,combinations
from collections import Counter
from z3 import Bool,Or,AtMost,Solver,is_true,sat
from separated_squares_smt_agent50 import core,cases,build

EDGES=((12,33),(13,35),(14,33),(14,34),(17,25),(17,27),(18,24),(19,26),(20,29),(21,31),(22,29),(23,30))
OUTER=((12,19,23),(13,16,20),(15,16,22),(15,18,21),(24,31,35),(25,28,32),(26,28,34),(27,30,32))

def construct():
    c=core(3);bits,pa,pb=next(cases(3));assert bits==(0,)*6
    a,b,ia,ib,fixed,full=build(c,pa,pb,5)
    adj={v:set(ns) for v,ns in full.items()}
    for u,v in EDGES:adj[u].add(v);adj[v].add(u)
    for i,block in enumerate(OUTER):
        z=36+i;adj[z]=set(block)
        for v in block:adj[v].add(z)
    assert len(adj)==56 and all(len(ns)==3 for ns in adj.values())
    left=set(a)|{100+t for t in c[3]}|{36+i for i,block in enumerate(OUTER) if block[0] in ib}
    assert all(not(adj[v]&left) for v in left)
    assert all(adj[v]<=left for v in adj.keys()-left)
    c4s={tuple(sorted((u,v,x,y))) for u,v in combinations(sorted(left),2)
         for x,y in combinations(sorted(adj[u]&adj[v]),2)}
    assert c4s=={tuple(range(100+4*j,104+4*j)) for j in range(3)},c4s
    def dist(S,T):
        seen=set(S);front=set(S);d=0
        while front:
            if front&T:return d
            front=set().union(*(adj[v] for v in front))-seen;seen|=front;d+=1
        return float('inf')
    ds=[dist(set(q),set(r)) for q,r in combinations(c4s,2)]
    assert min(ds)==5,ds
    return adj,c4s

def weight(adj,deleted,marked):
    V=adj.keys()-deleted
    deg={v:len(adj[v]&V) for v in V}
    assert all(deg[v]<=2 for v in marked)
    w=sum(4 if v in marked else (12,8,5,4)[deg[v]] for v in V)
    # Safe upper bound on the special-component correction: add 1 for
    # every C8 with exactly three marks, not only the exceptional patterns.
    unseen=set(V);special=exception=0
    while unseen:
        v=unseen.pop();comp={v};front={v}
        while front:
            front=set().union(*(adj[x] for x in front))&unseen
            unseen-=front;comp|=front
        if marked&comp and min(deg[v] for v in comp)>=2:
            special+=1
            if len(comp)==8 and all(deg[v]==2 for v in comp) and len(marked&comp)==3:exception+=1
    return w,w-2*special+exception

def main():
    adj,c4s=construct();Q=set().union(*map(set,c4s))
    best_unmarked=1000;best_marked=1000;witness=None
    for ts in product(*(range(4*j,4*j+4) for j in range(3))):
        S=set(ts)|{100+(t^1) for t in ts}
        P=set().union(*(({v}|adj[v])-Q for v in S))
        R=P-set(ts);base=Q|set(ts)
        assert len(R)==9
        target=4*(56-3*len(S))
        u,_=weight(adj,Q|P,set())
        best_unmarked=min(best_unmarked,u-target)
        for bits in product((False,True),repeat=len(R)):
            M={v for v,b in zip(sorted(R),bits) if b}
            deleted=base|(R-M)
            w,corrected=weight(adj,deleted,M)
            if corrected-target<best_marked:
                best_marked=corrected-target
                witness=(sorted(S),sorted(M),w-target,corrected-target)
    print('minimum mixed-state unmarked excess',best_unmarked,flush=True)
    print('minimum marked corrected excess',best_marked,'witness',witness,flush=True)
    assert best_unmarked>=4
    # Independently find a true dominating set of size <=18.
    X={v:Bool('d_'+str(v)) for v in adj}
    solver=Solver()
    for v in adj:solver.add(Or(*(X[u] for u in ({v}|adj[v]))))
    solver.add(AtMost(*X.values(),18));assert solver.check()==sat
    model=solver.model();D={v for v,x in X.items() if is_true(model.eval(x,model_completion=True))}
    assert len(D)<=18 and all(({v}|adj[v])&D for v in adj)
    print('CLOSED_GRAPH',len(adj),'square_distances_min',5,'dominating set',sorted(D),flush=True)
if __name__=='__main__':main()
