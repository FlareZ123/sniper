"""Exact structural diagnostics for Agent22's subcubic fort realization.
No external dependency for structural tests; optional SciPy MILP is only diagnostic.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import defaultdict, deque
import argparse

class Graph:
    def __init__(self):
        self.adj = []
        self.side = []
        self.mark = set()
        self.baseline = []
        self.blocks = {}
        self.ports = []
        self.dummies = set()
    def new(self, side):
        self.side.append(side)
        self.adj.append(set())
        return len(self.adj)-1
    def edge(self, u, v):
        assert u != v and self.side[u] != self.side[v] and v not in self.adj[u]
        self.adj[u].add(v)
        self.adj[v].add(u)
    def pair(self, u, v):
        assert u != v and u not in self.mark and v not in self.mark
        self.mark.update((u,v))
        self.baseline.append({u,v})
    def shield(self, e):
        p = self.new(1-self.side[e]); self.edge(e,p)
        for _ in range(2):
            q = self.new(self.side[e]); self.edge(p,q)
            l,r = (self.new(1-self.side[e]) for _ in range(2))
            self.edge(q,l); self.edge(q,r); self.pair(l,r)
    def protected(self, terminals, side=1):
        e=self.new(side)
        for u in terminals: self.edge(e,u)
        self.shield(e)
        return e
    def fort(self, S):
        return bool(S) and all(v in S or len(N&S)!=1 for v,N in enumerate(self.adj))
    def check(self):
        assert max(map(len,self.adj))<=3
        assert all(self.side[u]!=self.side[v] and u in self.adj[v] for u,N in enumerate(self.adj) for v in N)
        seen={0}; todo=[0]
        while todo:
            for v in self.adj[todo.pop()]-seen:
                seen.add(v); todo.append(v)
        assert len(seen)==len(self.adj)
        assert len(self.mark)==2*len(self.baseline)
        assert all(self.fort(P) for P in self.baseline)
        assert not self.mark.intersection(v for B in self.blocks.values() for v in B)
    def lift(self,S):
        return {v for x in S for v in self.blocks[x]}

def check_system(n, edges):
    # Two activation pairs, original equalities, and ternary replacement.
    a,b=n,n+1
    pairs=[((j,0),(j,1)) for j in range(n+2)]
    C=list(pairs); gates=[]
    def add(s,p,q):
        x,y=('x',len(gates)),('y',len(gates))
        gates.append((s,p,q,x,y))
        C.extend(((p[0],p[1],x),(q[0],q[1],y),(s,x,y)))
    for v in range(n): add((v,0),pairs[a],pairs[b])
    for u,v in edges:
        for j in (a,b): add((j,0),pairs[u],pairs[v])
    return C,gates,pairs

def realization(C, eqpair, copies=1):
    g=Graph(); allC=list(C); dummy=('dummyL','dummyR')
    allC.extend((d,*eqpair) for d in dummy)
    for k in range(copies):
        inc=defaultdict(list)
        for A in allC:
            assert 1<=len(A)<=3 and len(set(A))==len(A)
            a,b=g.new(1),g.new(1); g.pair(a,b)
            for x in A:
                c=g.new(0); inc[x].append(c)
                g.edge(a,c); g.edge(b,c)
        ports=[]
        for x,cs in inc.items():
            spine=[g.new(0) for _ in cs]
            g.blocks[(k,x)]=cs+spine
            for u,v in zip(cs,spine): g.protected((u,v))
            for u,v in zip(spine,spine[1:]): g.protected((u,v))
            if x in dummy:
                assert len(cs)==1
                ports.append((dummy.index(x),g.protected((spine[0],))))
                g.dummies.add((k,x))
        g.ports.append([p for _,p in sorted(ports)])
    for k in range(copies-1): g.protected((g.ports[k][1],g.ports[k+1][0]),side=0)
    g.check()
    return g

def covers(n,edges):
    for mask in range(1<<n):
        W={v for v in range(n) if mask>>v&1}
        if all(u in W or v in W for u,v in edges): yield W

def stop_lifts(n,edges,gates,pairs):
    for W in covers(n,edges):
        for A in ((n,), (n+1,), (n,n+1)):
            S={x for j in W|set(A) for x in pairs[j]}
            for s,p,q,x,y in gates:
                if s in S and p[0] in S:S.add(x)
                if s in S and q[0] in S:S.add(y)
            yield S

def exhaustive_shield():
    # e=0, p=1, q0,q1=2,5, leaves 3,4,6,7, two external terminals 8,9.
    g=Graph(); e=g.new(1); g.shield(e)
    for _ in range(2): g.edge(e,g.new(0))
    count=0
    for mask in range(1<<len(g.adj)):
        S={v for v in range(len(g.adj)) if mask>>v&1}
        # External terminals' own rules are irrelevant; checker e's rule also
        # not needed to exclude all vertices of the private shield and e.
        if len(S&g.mark)<=1 and all(v in S or len(g.adj[v]&S)!=1 for v in range(1,8)):
            assert not S.intersection(range(8)); count+=1
    return count

def milp_min(g,weights):
    import numpy as np
    from scipy.optimize import milp, Bounds, LinearConstraint
    from scipy.sparse import lil_matrix
    N=len(g.adj); rows=1+sum(map(len,g.adj)); M=lil_matrix((rows,N)); lower=np.zeros(rows)
    M[0,:]=1; lower[0]=1; r=1
    for v,adj in enumerate(g.adj):
        for u in adj:
            M[r,v]=1
            for w in adj: M[r,w]=1
            M[r,u]=-1; r+=1
    ans=milp(np.array([float(w) for w in weights]),integrality=np.ones(N),bounds=Bounds(0,1),constraints=LinearConstraint(M.tocsr(),lower,np.full(rows,np.inf)),options={'time_limit':30,'mip_rel_gap':0})
    assert ans.success, ans.message
    S={v for v,x in enumerate(ans.x) if x>0.5}
    assert g.fort(S)
    value=sum((weights[v] for v in S),Q(0)); assert value>=1,(value,S)
    return value

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--milp',action='store_true');args=ap.parse_args()
    print('shield admissible external assignments:',exhaustive_shield())
    graphs=forts=baseline=vertices=0
    for n in range(2,5):
        poss=list(combinations(range(n),2))
        for mask in range(1,1<<len(poss)):
            E=[e for i,e in enumerate(poss) if mask>>i&1]
            C,gates,pairs=check_system(n,E);g=realization(C,pairs[0])
            graphs+=1;baseline+=len(g.baseline);vertices+=len(g.adj)
            for S in stop_lifts(n,E,gates,pairs):
                assert all(len(set(A)&S)!=1 for A in C)
                assert g.fort(g.lift({(0,x) for x in S}));forts+=1
    print('graphs, vertices, baseline forts, lifted forts:',graphs,vertices,baseline,forts)
    for n,E,weight,copies in [(2,[(0,1)],Q(1),2),(3,[(0,1),(1,2),(0,2)],Q(1,2),1),(5,[(i,(i+1)%5) for i in range(5)],Q(1,3),1)]:
        C,gates,pairs=check_system(n,E);g=realization(C,pairs[0],copies)
        w=[Q(1,2) if v in g.mark else Q(0) for v in range(len(g.adj))]
        for k in range(copies):
            for v in range(n):w[g.blocks[(k,(v,0))][0]]=weight
            for S in stop_lifts(n,E,gates,pairs):
                F=g.lift({(k,x) for x in S});assert g.fort(F) and sum(w[v] for v in F)>=1
        print('example n,copies,V,baseline,total=',n,copies,len(g.adj),len(g.baseline),sum(w))
        if args.milp:print('  MILP diagnostic:',milp_min(g,w))
    print('PASS')
if __name__=='__main__':main()
