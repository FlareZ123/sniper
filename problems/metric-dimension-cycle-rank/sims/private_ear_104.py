#!/usr/bin/env python3
"""Exact finite regression for private-ear elimination (A104, #5844).
Standalone BFS/ancestry checker; no solver, floating point, or third-party packages.
Enumerates all private states for each fixed nonprivate assignment on small instances.
Larger all-private instances are checked directly. Sampling is not a universal proof.
"""
from collections import Counter, deque
from itertools import combinations, product
import argparse, random

class Graph:
    def __init__(self, par, sinks):
        self.par=tuple(par); self.sinks=tuple(map(tuple,sinks)); self.np=len(par)
        self.n=self.np+len(sinks); self.adj=[[] for _ in range(self.n)]
        self.anc=[(0,)]; self.h=[0]*self.n
        for i,p in enumerate(par[1:],1):
            self.edge(i,p); self.anc.append(self.anc[p]+(i,)); self.h[i]=self.h[p]+1
        for z,ss in enumerate(sinks,self.np):
            assert len(ss) in (2,3) and len(ss)==len(set(ss))
            assert len({self.h[v] for v in ss})==1
            self.h[z]=self.h[ss[0]]+1
            for v in ss:self.edge(v,z)
        self.valid=all(len(a)>=2 for a in self.adj) and all(
            all(d>=0 for i,d in enumerate(self.bfs(0 if v else 1,v)) if i!=v)
            for v in range(self.n))
        if not self.valid:return
        self.D=[self.bfs(v) for v in range(self.n)]; assert self.D[0]==self.h
        self.desc=[{u for u in range(self.np) if v in self.anc[u]} for v in range(self.np)]
        self.touch=[{z for z,ss in enumerate(sinks,self.np) if X.intersection(ss)} for X in self.desc]
        self.codes=[tuple(self.D[v][s]-self.h[v] for s in range(self.n)) for v in range(self.n)]
    def edge(self,v,w):self.adj[v].append(w);self.adj[w].append(v)
    def bfs(self,v,removed=-1):
        d=[-1]*self.n;d[v]=0;Q=deque([v])
        while Q:
            x=Q.popleft()
            for y in self.adj[x]:
                if y!=removed and d[y]<0:d[y]=d[x]+1;Q.append(y)
        return d
    def lca(self,a,b):return max(i for i,(x,y) in enumerate(zip(self.anc[a],self.anc[b])) if x==y)
    def sep(self,M,x,y):return any(self.codes[x][s]!=self.codes[y][s] for s in M)
    def good(self,M,K):return all(self.sep(M,x,y) for x,y in K)
    def drs(self,M):return len({tuple(self.codes[v][s] for s in M) for v in range(self.n)})==self.n
    def cand(self,z,p,q,w):
        d=self.lca(q,w);e=max(self.lca(p,q),self.lca(p,w));D=max(d,e);k=self.h[p]
        L=[]
        for h in range(e+1,d+2):
            x=self.anc[p][h];u=self.anc[q][h-1];L.append((x,u))
            for y in range(1,self.np):
                if self.par[y]==u and y!=x and q not in self.desc[y] and w not in self.desc[y]:L.append((x,y))
        for h in range(D+1,k+1):
            L.extend((self.anc[p][h],self.anc[a][h]) for a in (q,w))
        return L
    def free_components(self,parents,b):
        M={0,b}; F=[set() for _ in range(self.n)]; V={};K={}
        for z,ss in enumerate(self.sinks,self.np):
            p=parents[z-self.np]; co=tuple(a for a in ss if a!=p)
            for a in co:F[a].add(z);F[z].add(a)
            if len(ss)==2:M.add(z)
            if z==b:M.update(co)
            elif len(ss)==3:V[z]=(z,p,*co); K[z]=self.cand(*V[z])
        unseen=set(range(self.n));free={}
        while unseen:
            a=min(unseen);C={a};Q=[a]
            for u in Q:
                for v in F[u]-C:C.add(v);Q.append(v)
            unseen-=C;edges=sum(len(F[u]) for u in C)//2
            ks=[pair for z in C if z in K for pair in K[z]]
            if edges>=len(C) or b in C or 0 in C:
                M|=C;continue
            if len(C)==3 and len(C&V.keys())==1:
                z=next(iter(C&V.keys()));assert C==set(triple(V[z]));free[z]=V[z];continue
            # Independently search the one-hole component certificate; no reliance
            # on the published construction's particular choice of the hole.
            hole=next((v for v in sorted(C-M) if self.good(C-{v},ks)),None)
            assert hole is not None,(self.par,self.sinks,parents,b,C,ks)
            M|=C-{hole}
        assert all(self.good(M,K[z]) for z in K if z not in free)
        assert M&set(range(1,self.np))
        return M,free,K

def triple(v):z,p,q,w=v;return z,q,w

def state(v,o):return {a for i,a in enumerate(triple(v)) if i!=o}

def private(g,v,M,C):
    z,p,q,w=v; D=max(g.lca(a,b) for a,b in combinations((p,q,w),2)); k=g.h[p]
    roots=[g.anc[a][D+1] for a in (p,q,w)]
    if any(g.touch[u]!={z} for u in roots):return None
    X=[g.desc[u] for u in roots];ports=[g.anc[a][D] for a in (p,q,w)]
    R=set.union(*X)|{z};L=k-D+1
    assert all(len(xx)==L-1 for xx in X)
    assert len(set(ports))<=2
    ext=set(range(g.n))-R
    for u in ext:
        m=min(g.D[u][a] for a in ports)
        assert g.D[u][z]==L+m
        assert all(g.D[u][a]==min(g.D[u][b]+L-1,m+L+1) for a,b in zip((p,q,w),ports))
        C['exterior_formula_vertices']+=1
    boundary=None
    if ports[1]!=ports[2]:
        o=0;C['distinct_cotree_ports']+=1
        for u in ext:assert g.codes[u][z]==1+min(g.codes[u][q],g.codes[u][w])
    else:
        C['same_cotree_port']+=1
        for u in ext:assert g.codes[u][q]==g.codes[u][w]
        inside=M&R
        if inside:
            # Omit a cotree parent whose ordinary family the fixed mark covers.
            o=1 if inside&(X[0]|X[1]) else 2
            C['fixed_interior_support']+=1
        else:
            o=1;assert ports[0]!=ports[1];boundary=(ports[0],ports[1]);C['boundary_conditions']+=1
    S=state(v,o)
    for y in R-{z}:
        for x in ext:
            if x<g.np and g.h[x]==g.h[y]:
                assert g.sep(S,x,y),(g.par,g.sinks,v,M,ports,o,x,y)
                C['mixed_pairs']+=1
    return R,ports,S,boundary

def assignments(free):
    ids=list(free)
    for os in product(range(3),repeat=len(ids)):
        M=set()
        for z,o in zip(ids,os):M|=state(free[z],o)
        yield M

def has_cycle(g,M,free,K):
    adj={z:set() for z in free}
    for z in free:
        for x,y in K[z]:
            if g.sep(M,x,y):continue
            sizes={t:sum(g.sep({v},x,y) for v in triple(free[t])) for t in free if t!=z}
            if not any(n>=2 for n in sizes.values()):adj[z].update(t for t,n in sizes.items() if n==1)
    live=set(free)
    while live:
        z=next((z for z in live if not adj[z]&live),None)
        if z is None:return True
        live.remove(z)
    return False

def check(g,parents,b,C,max_vars=6):
    M,V,K=g.free_components(parents,b);E={};N={}
    for z,v in V.items():
        e=private(g,v,M,C)
        if e is None:N[z]=v
        else:E[z]=e
    if not E:return
    C['instances_with_ears']+=1; C['ears']+=len(E)
    for z,t in combinations(E,2):
        assert not E[z][0]&E[t][0]
        assert not set(E[z][1])&E[t][0] and not set(E[t][1])&E[z][0]
    actual=set().union(*(e[2] for e in E.values()))
    full={a for z in E for a in triple(V[z])}
    privatevars={z:V[z] for z in E}
    nonprivatepairs=[p for z in N for p in K[z]]
    privatepairs=[p for z in E for p in K[z]]
    if not N:
        assert g.drs(M|actual),(g.par,g.sinks,parents,b,M,V,E)
        C['all_private_DRS']+=1
        if len(V)>1:C['multi_private_DRS']+=1
        if has_cycle(g,M,V,K):C['all_private_cyclic_dependency']+=1
    else:C['mixed_instances']+=1
    if len(V)>max_vars:return
    for T in assignments(N):
        outer=M|T
        reduced=g.good(outer|full,nonprivatepairs) and all(
            e[3] is None or g.sep(outer|(full-set(triple(V[z]))),*e[3]) for z,e in E.items())
        new=outer|actual
        pred=g.good(new,nonprivatepairs+privatepairs)
        assert pred==g.drs(new)
        assert pred==reduced,(g.par,g.sinks,parents,b,V,E,T,pred,reduced)
        feasible=False
        for S in assignments(privatevars):
            test=outer|S; good=g.good(test,nonprivatepairs+privatepairs)
            assert good==g.drs(test)
            feasible|=good;C['literal_assignments']+=1
        assert feasible==reduced,(g.par,g.sinks,parents,b,V,E,T,feasible,reduced)
        C['fixed_nonprivate_assignments']+=1
        if reduced:C['reduced_feasible']+=1
        else:C['reduced_infeasible']+=1
        if g.good(outer|full,nonprivatepairs) and not reduced:C['necessary_boundary_rejection']+=1

def port_graph(rng,nports,edges,perturb=0):
    par=[-1]+[0]*nports;h=[0]+[1]*nports;sinks=[]
    for a,b in edges:
        if rng.randrange(2):a,b=b,a
        L=rng.randrange(1,5);ss=[]
        for u in (a,a,b):
            for _ in range(L):par.append(u);h.append(h[u]+1);u=len(par)-1
            ss.append(u)
        sinks.append(tuple(ss))
    for _ in range(perturb):
        H=rng.randrange(2,max(h)+1);row=[i for i in range(len(h)) if h[i]==H]
        if len(row)>=2:sinks.append(tuple(rng.sample(row,3 if len(row)>=3 and rng.randrange(2) else 2)))
    return Graph(par,sinks)

def random_graph(rng):
    np=rng.randrange(5,15);par=[-1];h=[0]
    for v in range(1,np):
        p=rng.choice([i for i in range(v) if h[i]<4]);par.append(p);h.append(h[p]+1)
    pool=[]
    for H in range(1,5):
        row=[v for v in range(np) if h[v]==H];pool+=list(combinations(row,2))+list(combinations(row,3))
    if not pool:return None
    return Graph(par,[rng.choice(pool) for _ in range(rng.randrange(1,9))])

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=800);ap.add_argument('--seed',type=int,default=1045844);args=ap.parse_args()
    rng=random.Random(args.seed);C=Counter()
    # Explicit three-ear port path with a gate at an end. A132's support
    # graph has no arcs since all BFS parents are distinct pure leaves.
    g=Graph([-1,0,0,0,0,1,1,2,2,3,3,4,4,2],[(5,6,7),(9,10,8),(11,12,13)])
    assert g.valid
    check(g,[7,8,13],4,C)
    for i in range(args.trials):
        n=rng.randrange(2,7);edges=[(j,rng.randrange(1,j)) for j in range(2,n+1)]
        for _ in range(rng.randrange(3)):
            edges.append(tuple(rng.sample(range(1,n+1),2)))
        g=port_graph(rng,n,edges,perturb=i%3)
        assert g.valid
        for _ in range(2):check(g,[rng.choice(s) for s in g.sinks],rng.randrange(1,g.n),C)
        if i%5==0:
            g=random_graph(rng)
            if g is not None and g.valid:check(g,[rng.choice(s) for s in g.sinks],rng.randrange(1,g.n),C)
    print('COUNTS',dict(sorted(C.items())),flush=True)
    for k in ('distinct_cotree_ports','same_cotree_port','boundary_conditions','mixed_pairs','multi_private_DRS','mixed_instances','literal_assignments','all_private_cyclic_dependency'):
        assert C[k],k
    print('PASS: exterior formulas, mixed-pair dominance, exact elimination per nonprivate assignment, all-private construction')
if __name__=='__main__':main()
