#!/usr/bin/env python3
"""Mask-free C7 u1 exclusion using simultaneous sparse endpoint prefixes.
See shared-sparse-agent28.md for the implication from literal winning rules.
Only standard library. The CNF is a necessary-condition relaxation.
"""
from itertools import product, combinations
import argparse
Q=range(5); N=7
class CNF:
    def __init__(self): self.n=875; self.cs=[]; self.cache={}
    def new(self): self.n+=1; return self.n
    def add(self,*cs): self.cs.append(tuple(cs))
    def atleast(self,L,k,guard=()):
        if k<=0:return
        if k>len(L):self.add(*guard);return
        for S in combinations(L,len(L)-k+1):self.add(*guard,*S)
    def atmost(self,L,k,guard=()):
        self.atleast([-v for v in L],len(L)-k,guard)
    def exact(self,L,k=1,guard=()): self.atleast(L,k,guard);self.atmost(L,k,guard)
    def threshold(self,L,k):
        L=tuple(sorted(L));key=L,k
        if key in self.cache:return self.cache[key]
        v=self.new();self.cache[key]=v
        self.atleast(L,k,(-v,));self.atmost(L,k-1,(v,));return v
    def AND(self,L):
        v=self.new()
        for z in L:self.add(-v,z)
        self.add(v,*(-z for z in L));return v
    def OR(self,L):return -self.AND([-z for z in L])
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.cs),file=f)
            for cl in self.cs:print(*cl,0,file=f)
        print(path,self.n,len(self.cs),flush=True)
def X(i,a,c,b):
    assert b not in (a,c),(i,a,c,b)
    return 1+((5*(i%N)+a)*5+c)*5+b

def G(i,d,a,c,b):return X(i,a,c,b) if d==1 else X(i,c,a,b)
def row(i,d,a,b):return [G(i,d,a,c,b) for c in Q if c!=b]
def col(i,d,c,b):return [G(i,d,a,c,b) for a in Q if a!=b]
def legal_map(i,d,a):return {(x,z):G(i,d,a,x,z) for x,z in product(Q,repeat=2) if z not in (x,a)}

def special(C,i,d,a,A,guard):
    M=legal_map(i,d,a)
    for (x,z),v in M.items():
        if z not in A:C.add(*guard,-v)
    for z in A:
        C.add(*guard,*(M[x,z] for x in A if (x,z) in M))
        C.atmost([M[x,z] for x in Q if x not in A and (x,z) in M],1,guard)

def multi(C,i,d,a,A,guard):
    M=legal_map(i,d,a)
    for z in A:C.atleast([M[x,z] for x in Q if (x,z) in M],2,guard)

def local(C,i,a,b,c=None):
    if c is None:
        # edge i,i+1=(a,b)
        L={x:X(i,x,b,a) for x in Q if x!=a};R={y:X(i+1,a,y,b) for y in Q if y!=b};e=b
        il,ir=i-1,i+2;guard=()
    else:
        # missed center i of color b, endpoints a,c
        L={x:X(i-1,x,b,a) for x in Q if x!=a};R={y:X(i+1,b,y,c) for y in Q if y!=c};e=c
        il,ir=i-2,i+2;guard=(X(i,a,c,b),)
    C.atleast(list(L.values())+list(R.values()),2,guard)
    for x,y in product(L,R):
        A=set(Q)-{a,x};B=set(Q)-{e,y}
        T=guard+tuple(v for k,v in L.items() if k!=x)+tuple(v for k,v in R.items() if k!=y)
        if (c is None and A==B) or (c is not None and len(A&B)==1):C.add(*T)
        else:
            special(C,il,-1,a,A,T);special(C,ir,1,e,B,T)
    for Y in combinations(R,2):
        T=guard+tuple(L.values())+tuple(v for k,v in R.items() if k not in Y)
        multi(C,ir,1,e,set(Q)-{e,*Y},T)
    for Y in combinations(L,2):
        T=guard+tuple(R.values())+tuple(v for k,v in L.items() if k not in Y)
        multi(C,il,-1,a,set(Q)-{a,*Y},T)

def factors(C,i,b):
    F={}
    for d in (-1,1):
        for a,z,t in product(Q,repeat=3):
            if a==b or z==t:continue
            v=C.new();F[d,a,z,t]=v
            for u in Q:
                if u not in (a,z):C.add(G(i+d,d,b,u,a),G(i+2*d,d,a,z,u),G(i+3*d,d,u,t,z),v)
    for a,c,z,t in product(Q,repeat=4):
        if b not in (a,c) and z!=t:C.add(X(i,a,c,b),-F[-1,a,z,t],-F[1,c,t,z])

PAIRS=list(combinations(Q,2))
STATES=[]
for E in PAIRS:
    for H in combinations(sorted(set(Q)-set(E)),2):
        j=next(iter(set(Q)-set(E)-set(H)))
        for u in E:
            v=next(x for x in E if x!=u)
            STATES.append((E,H,{H[0]:u,H[1]:u,j:v}))
assert len(STATES)==60

def endpoint(C,j,d,b,triples=True,dense=True):
    """Use one actual-minimal trajectory for all compatible critical contexts.
    Edge and missed triple contexts share the fixed endpoint and first safe set.
    A selected state is required only when at least one context is active.
    """
    edge=[];tri=[]
    for a in Q:
        if a==b:continue
        P=C.threshold(col(j-d,d,b,a),1)
        R3=C.threshold(row(j,d,a,b),3)
        edge.append((a,C.AND([-P,-R3])))
    if triples:
        for z,a in product(Q,repeat=2):
            if z in (a,b):continue
            P=C.threshold(col(j-2*d,d,z,a),1)
            R3=C.threshold(row(j,d,z,b),3)
            M=G(j-d,d,a,b,z)
            tri.append((a,C.AND([-P,-R3,-M])))
    ae=C.OR([v for a,v in edge]);active=C.OR([v for a,v in edge+tri]);layers=[]
    # shared initial safe set = heavy outputs of first interior map
    Hfirst={u:C.threshold(row(j+d,d,b,u),2) for u in Q if u!=b}
    keys=[]
    for t in range(3):
        K={E:C.new() for E in PAIRS};C.atmost(list(K.values()),1);keys.append(K)
    for t in range(4):
        V=[]
        for E,H,P in STATES:
            if t==0 and b in E:continue
            v=C.new();V.append((E,H,P,v))
            C.add(-v,active if t<3 else ae)
            if t==0:
                for u,k in Hfirst.items():C.add(-v,k if u in E else -k)
                for c,u in P.items():C.add(-v,-G(j+d,d,b,c,u))
            if t>0:C.add(-v,keys[t-1][E])
            if t<3:C.add(-v,keys[t][H])
        C.add(-(active if t<3 else ae),*(x[3] for x in V))
        # At most one state isn't needed for the necessary relaxation;
        # every winner can set precisely one per active stage.
        layers.append(V)
    for t in range(3):
        for E,H,P,v in layers[t]:
            for E2,H2,P2,w in layers[t+1]:
                if H!=E2:continue
                for c,u in P2.items():C.add(-v,-w,-G(j+(t+2)*d,d,P[u],c,u))
    for contexts,t in ((edge,3),(tri,2)):
        for a,h in contexts:
            for E,H,P,v in layers[t]:
                if a not in H:C.add(-h,-v);continue
                for c,u in P.items():
                    if c!=a:C.add(-h,-v,G(j+(t+2)*d,d,u,a,c))
    # Optional normalized critical edge: retain actual dense reverse prefixes,
    # and exclude all four intersections with the common sparse trajectory.
    if dense and (j,d,b)==(1,1,1):
        D=[]
        for t in range(4):
            dt={(u,c):C.new() for u,c in product(Q,repeat=2) if u!=c};D.append(dt)
            if t==0:
                for (u,c),v in dt.items():
                    if u!=0:C.add(X(6,c,0,u),v)
            else:
                for (u,k),v in D[t-1].items():
                    for c in Q:
                        if c!=k:C.add(-v,X(6-t,c,u,k),dt[k,c])
        for t,V in enumerate(layers):
            for E,H,P,v in V:
                for c,u in P.items():C.add(-v,-D[3-t][c,u])

# Additional direct heavy-rectangle clauses: when neighboring endpoint counts
# are both light and at least one is zero, the middle hit is mandatory. This
# is implied by local density but exposes the count variables to propagation.
def heavy_rect(C,i,a,b,c):
    p=col(i-1,1,b,a);r=row(i+1,1,b,c)
    H=X(i,a,c,b);p1=C.threshold(p,1);p2=C.threshold(p,2);r1=C.threshold(r,1);r2=C.threshold(r,2)
    C.add(H,p1,r2);C.add(H,p2,r1)

def build(case,out,shared,triples,localcuts,fact):
    C=CNF()
    for i,a,c in product(range(N),Q,Q):C.exact([X(i,a,c,b) for b in Q if b not in (a,c)])
    nworld=0
    for w in product(Q,repeat=N):
        if all(w[i]!=w[(i+1)%N] for i in range(N)):
            C.add(*(X(i,w[i-1],w[(i+1)%N],w[i]) for i in range(N)));nworld+=1
    assert nworld==16380
    for i,a in product(range(N),Q):
        for d in (-1,1):C.exact([C.threshold(row(i,d,a,b),2) for b in Q if b!=a],2)
    for i,a,b in product(range(N),Q,Q):
        if a==b:continue
        L=col(i,1,b,a);R=row(i+1,1,a,b)
        P=C.threshold(L,2);T=C.threshold(R,2);C.add(P,T);C.add(-P,-T)
        C.atleast(L+R,2)
        if localcuts:local(C,i,a,b)
        for c in Q:
            if c==b:continue
            C.atleast(col(i-1,1,b,a)+row(i+1,1,b,c),2,(X(i,a,c,b),))
            heavy_rect(C,i,a,b,c)
            if localcuts:local(C,i,a,b,c)
    if fact:
        for i,b in product(range(N),Q):factors(C,i,b)
    Y=(0,2) if case=='u0' else (2,3)
    for v in col(0,1,1,0):C.add(-v)
    for y in Q:
        if y!=1:
            v=X(1,0,y,1);C.add(v if y in Y else -v)
    if shared:
        for j,d,b in product(range(N),(-1,1),Q):endpoint(C,j,d,b,triples)
    else:endpoint(C,1,1,1,triples)
    C.write(out)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('case',choices=['u0','u1']);p.add_argument('out');p.add_argument('--one',action='store_true');p.add_argument('--no-triples',action='store_true');p.add_argument('--no-local',action='store_true');p.add_argument('--no-factor',action='store_true');a=p.parse_args();build(a.case,a.out,not a.one,not a.no_triples,not a.no_local,not a.no_factor)
