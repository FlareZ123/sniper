#!/usr/bin/env python3
"""Exact combinatorial construction and optional MILP regression for k=2 gap reduction."""
import argparse
import itertools
import random


def construct(formula):
    variables=sorted({abs(lit) for clause in formula for lit in clause})
    assert variables and all(1<=len(c)<=3 for c in formula)
    vertices=[]; edges=[]; pairs=[]; blocks=[]; used=set()
    def vertex():
        vertices.append(len(vertices)); return vertices[-1]
    def edge(u,v):
        edges.append((u,v)); return len(edges)-1
    def path(u,v,n):
        points=[u]+[vertex() for _ in range(max(2,n)-1)]+[v]
        return [edge(x,y) for x,y in zip(points,points[1:])]
    def pair(e,f):
        assert e not in used and f not in used and e!=f
        used.update((e,f));pairs.append((e,f))
    s=vertex();prev=s; vports={}
    for i in variables:
        a,b=vertex(),vertex(); bridge=edge(prev,a);prev=b
        branches=[]
        for val in (False,True):
            forbidden=[(j,k) for j,c in enumerate(formula) for k,l in enumerate(c)
                       if abs(l)==i and (l>0)!=val]
            P=path(a,b,1+len(forbidden));branches.append(P)
            for e,occ in zip(P[1:],forbidden):vports[occ]=e
        pair(branches[0][0],branches[1][0]);blocks.append((bridge,branches))
    for j,c in enumerate(formula):
        a,b=vertex(),vertex();bridge=edge(prev,a);prev=b
        if len(c)==1:
            branches=[path(a,b,2)]
            eports=[branches[0][0]]
        elif len(c)==2:
            branches=[path(a,b,2),path(a,b,2)]
            pair(branches[0][0],branches[1][0]);eports=[P[1] for P in branches]
        else:
            x,y=vertex(),vertex();P1=path(a,b,2);stem=path(a,x,2);tail=path(y,b,2)
            P2=path(x,y,2);P3=path(x,y,2)
            pair(P1[0],stem[0]);pair(P2[0],P3[0]);eports=[P1[1],P2[1],P3[1]]
            branches=[P1,stem+P2+tail,stem+P3+tail]
        for k,e in enumerate(eports):pair(e,vports[j,k])
        blocks.append((bridge,branches))
    t=vertex();bridge=edge(prev,t);loops=[edge(s,s),edge(t,t)]
    return vertices,edges,pairs,blocks,bridge,loops


def graph_from_network(V,E,P):
    adj=[]; C=[]
    def add():
        adj.append(set());return len(adj)-1
    def link(u,v):
        assert u!=v and v not in adj[u];adj[u].add(v);adj[v].add(u)
    selectors=[];reward_blocks=[]
    for _ in V:
        a,x,y=add(),add(),add();C.append(a);link(a,x);link(a,y)
        selectors.append(x)
    for u,v in E:
        d,b,c=add(),add(),add();C.append(d);link(d,b);link(d,c)
        link(b,selectors[u]);link(c,selectors[v]);reward_blocks.append((d,b,c))
    used=set()
    for e,f in P:
        link(reward_blocks[e][0],reward_blocks[f][0]);used.update((e,f))
    for e in range(len(E)):
        if e in used:continue
        r,l,h=add(),add(),add();C.append(r);link(r,l);link(r,h);link(r,reward_blocks[e][0])
    C=set(C);assert len(adj)==3*len(C)
    assert max(map(len,adj))<=4
    assert dominates(adj,C) and all(len(adj[v]-C)==2 for v in C)
    visited={0};todo=[0]
    while todo:
        for v in adj[todo.pop()]-visited:visited.add(v);todo.append(v)
    assert len(visited)==len(adj)
    return adj,C,selectors,reward_blocks


def dominates(adj,D):return all(v in D or adj[v]&D for v in range(len(adj)))

def brute_sat(formula):
    V=sorted({abs(lit) for c in formula for lit in c})
    return any(all(any(bool(a[abs(l)])==(l>0) for l in c) for c in formula)
               for bits in itertools.product((0,1),repeat=len(V)) for a in [dict(zip(V,bits))])

def paths(V,E,P,blocks,bridge,loops):
    for choice in itertools.product(*(b for _,b in blocks)):
        F={bridge,*loops}
        for (b,_),p in zip(blocks,choice):F.add(b);F.update(p)
        if not any(e in F and f in F for e,f in P):yield F

def gamma_milp(adj):
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    from scipy.sparse import lil_matrix
    n=len(adj);A=lil_matrix((n,n),dtype=float)
    for v,N in enumerate(adj):A[v,v]=1;A[v,list(N)]=1
    res=milp(np.ones(n),integrality=np.ones(n),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsc(),1,np.inf),options={'time_limit':30,'mip_rel_gap':0})
    assert res.status==0,res.message
    D={v for v,x in enumerate(res.x) if x>.5};assert dominates(adj,D)
    return len(D)

def check(formula,run_milp):
    V,E,P,blocks,bridge,loops=construct(formula)
    adj,C,X,R=graph_from_network(V,E,P)
    F=next(paths(V,E,P,blocks,bridge,loops),None);sat=brute_sat(formula)
    assert (F is not None)==sat
    if F is not None:
        Y={v for e in F for v in E[e]}
        D=(C-{R[e][0] for e in F})|{X[v] for v in Y}
        assert len(D)==len(C)-1 and dominates(adj,D)
    if run_milp:assert gamma_milp(adj)==len(C)-int(sat),(formula,len(C),sat)
    return sat,len(adj)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=200);p.add_argument('--milp',type=int,default=12);p.add_argument('--seed',type=int,default=10);a=p.parse_args();rng=random.Random(a.seed)
    cases=[[(1,),(-1,)],[(1,)],[(1,2),(-1,),(-2,)],[(1,2,3),(-1,),(-2,),(-3,)]]
    for _ in range(a.trials):
        n=rng.randrange(1,5);cases.append([tuple(v*rng.choice((-1,1)) for v in rng.sample(range(1,n+1),rng.randrange(1,min(3,n)+1))) for _ in range(rng.randrange(1,9))])
    s=0;mx=0
    for i,f in enumerate(cases):
        sat,n=check(f,i<a.milp);s+=sat;mx=max(mx,n)
    print(f'PASS {len(cases)} formulas ({s} SAT, {len(cases)-s} UNSAT), {min(a.milp,len(cases))} MILP optima, max graph order {mx}, seed {a.seed}')
