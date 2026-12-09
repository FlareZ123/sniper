#!/usr/bin/env python3
"""Exact CSP and ordinary-zero-forcing replay for the finite-distance reduction.
Run from sims directory; mixed_twin_cover_realization_agent14.py is in the
sibling upper-zero-forcing-complexity/sims directory. Python 3.10 + networkx.
"""
from collections import deque
from itertools import product, combinations
from pathlib import Path
import sys
import networkx as nx
try:
    from mixed_twin_cover_realization_agent14 import matrix, expand, force
except ModuleNotFoundError:
    sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'upper-zero-forcing-complexity'/'sims'))
    from mixed_twin_cover_realization_agent14 import matrix, expand, force

class CSP:
    def __init__(self):
        self.names=[]; self.dom=[]; self.f={}
    def var(self,name,domain):
        i=len(self.dom); self.names.append(name); self.dom.append(tuple(domain)); return i
    def rule(self,i,j,ok):
        assert i!=j
        if i>j:
            i,j=j,i; fn=ok; ok=lambda a,b:fn(b,a)
        self.f.setdefault((i,j),set()).update((a,b) for a,b in product(self.dom[i],self.dom[j]) if not ok(a,b))
    def states(self):
        past=[[] for _ in self.dom]
        for (i,j),f in self.f.items():past[j].append((i,f))
        s=[]
        def gen():
            j=len(s)
            if j==len(self.dom):
                yield tuple(s);return
            for b in self.dom[j]:
                if all((s[i],b) not in f for i,f in past[j]):
                    s.append(b); yield from gen(); s.pop()
        return set(gen())
    def graph(self):
        G=nx.Graph(); ix={}
        for i,D in enumerate(self.dom):
            for x in D:ix[i,x]=len(ix); G.add_node(ix[i,x])
            G.add_edges_from((ix[i,a],ix[i,b]) for a,b in combinations(D,2))
        for (i,j),f in self.f.items():G.add_edges_from((ix[i,a],ix[j,b]) for a,b in f)
        return G,ix
    def adjacent(self,s,S):
        for i,D in enumerate(self.dom):
            for a in D:
                if a==s[i]:continue
                t=s[:i]+(a,)+s[i+1:]
                if t in S:yield t
    def bfs(self,start,S,parents=False):
        assert start in S
        d={start:0}; pa={}; q=deque([start])
        while q:
            s=q.popleft()
            for t in self.adjacent(s,S):
                if t not in d:d[t]=d[s]+1;pa[t]=s;q.append(t)
        return (d,pa) if parents else d

PAIRS={3:(0,1),4:(0,2),5:(1,2)}
THIRD={x:3-sum(pair) for x,pair in PAIRS.items()}
def hanoi(C,d):
    X=[];Y=[];S=[]
    for i in range(d):
        x=C.var(f'X{i}',range(6)); y=C.var(f'Y{i}',range(3)); s=C.var(f'S{i}',(-1,0,1,2))
        C.rule(x,y,lambda a,b:a==b if a<3 else b in PAIRS[a])
        C.rule(x,s,lambda a,b:b==-1 or a==b)
        if i:
            C.rule(S[-1],s,lambda a,b:b==-1 or a==b)
            C.rule(S[-1],x,lambda a,b:b<3 or a==THIRD[b])
        X.append(x);Y.append(y);S.append(s)
    return X,Y,S

def hstate(d,peg,cert=-1):return tuple(v for _ in range(d) for v in (peg,peg,cert))
def legal_hanoi(a,b):
    diff=[i for i in range(len(a)) if a[i]!=b[i]]
    if not diff:return True
    if len(diff)!=1:return False
    i=diff[0];return all(a[j] not in (a[i],b[i]) for j in range(i))

def check_hanoi():
    counts=[]
    for d in range(1,8):
        C=CSP(); X,Y,S=hanoi(C,d); states=C.states(); a=hstate(d,0); b=hstate(d,2)
        ds=C.bfs(a,states); assert len(ds)==len(states)
        assert ds[b]>=3*((1<<d)-1)
        cert=hstate(d,2,2); assert cert in ds
        edges=0
        for x in states:
            assert sum(x[i]>=3 for i in X)<=1
            for y in C.adjacent(x,states):
                assert legal_hanoi(tuple(x[i] for i in Y),tuple(y[i] for i in Y));edges+=1
        counts.append((d,len(states),edges//2,ds[b],ds[cert]))
    return counts

def locked(C,k,q,d,forbids):
    X,Y,S=hanoi(C,d); L=[C.var('L0',(0,1))]; C.rule(S[-1],L[0],lambda a,b:b==0 or a==2)
    V=[]
    for j in range(k):
        l=C.var(f'L{j+1}',(0,1));v=C.var(f'V{j}',range(q+1))
        C.rule(L[-1],l,lambda a,b:b==0 or a==1)
        C.rule(l,v,lambda a,b:a==1 or b<q)
        L.append(l);V.append(v)
    for i,j,bad in forbids:C.rule(V[i],V[j],lambda a,b,bad=bad:(a,b) not in bad)
    def endpoint(word):return hstate(d,0)+(0,)+tuple(v for a in word for v in (0,a))
    return endpoint,V,L

def shortest_source(k,q,forbids,s,t):
    C=CSP(); V=[C.var(str(i),range(q)) for i in range(k)]
    for i,j,bad in forbids:C.rule(i,j,lambda a,b,bad=bad:(a,b) not in bad)
    S=C.states();return C.bfs(s,S).get(t),len(S)

def verify_force_path(C,states,pa,a,b):
    # Literal ordinary closure on the canonical direct 6n lift.
    G,ix=C.graph(); n=len(G); adj,blocks=expand(matrix(G),[2]*(3*n))
    base=sum(1<<(2*i) for i in range(3*n)); allv=set(G)
    seq=[b]
    while seq[-1]!=a:seq.append(pa[seq[-1]])
    seq.reverse();prev=None
    for s in seq:
        I={ix[i,x] for i,x in enumerate(s)};assert len(I)==len(C.dom) and not any(u in I and v in I for u,v in G.edges())
        B=base|sum(1<<(6*v+1) for v in allv-I)
        assert B.bit_count()==4*n-len(C.dom) and force(B,adj)
        if prev is not None:assert (B^prev).bit_count()==2
        prev=B
    return len(seq),n,max(dict(G.degree()).values())

def check_locked():
    cases=[(2,2,[(0,1,{(0,1),(1,0)})],(0,0),(1,1)),
           (3,2,[],(0,0,0),(1,1,1)),
           (3,2,[(0,1,{(0,0)}),(1,2,{(1,1)})],(1,0,1),(0,1,0)),
           (3,2,[(0,1,{(0,1),(1,0)}),(1,2,{(0,1),(1,0)})],(0,0,0),(1,1,1))]
    out=[]
    for k,q,F,s,t in cases:
        C=CSP();d=4; ep,V,L=locked(C,k,q,d,F);a,b=ep(s),ep(t);states=C.states();ds,pa=C.bfs(a,states,True)
        sd,N=shortest_source(k,q,F,s,t);assert len(ds)==len(states)
        if sd is None:assert ds[b]>=2*3*((1<<d)-1)+2
        else:assert ds[b]==sd
        for u in states:
            if not u[L[0]]:assert all(u[i]<q for i in V)
        lifts,n,deg=verify_force_path(C,states,pa,a,b)
        assert deg<=15
        out.append((k,N,sd,len(states),ds[b],lifts,n,deg))
    return out

def sat_gate(C,n,clauses,d):
    X,Y,S=hanoi(C,d)
    A=C.var('A',(0,1,2,3));B=C.var('B',(0,1)) # A=2 short; A=3 long
    C.rule(A,B,lambda a,b:a>=2 or a==b)
    C.rule(S[-1],A,lambda s,a:a!=3 or s==2)
    V=[];Q=[]
    for i in range(n+len(clauses)):
        D=(0,1,2) if i<n else tuple(range(len(clauses[i-n])+1)) # last is blank
        v=C.var(f'V{i}',D); q=C.var(f'Q{i}',(0,1)); blank=D[-1]
        C.rule(v,q,lambda a,b,blank=blank:b==0 or a!=blank)
        if Q:C.rule(Q[-1],q,lambda a,b:b==0 or a==1)
        V.append(v);Q.append(q)
    C.rule(A,Q[-1],lambda a,b:a!=2 or b==1)
    for j,cl in enumerate(clauses):
        for pos,(i,val) in enumerate(cl):
            C.rule(V[i],V[n+j],lambda a,b,pos=pos,val=val:b!=pos or a!=1-val)
    tail=tuple(v for i in V for v in (C.dom[i][-1],0))
    return hstate(d,0)+(0,0)+tail,hstate(d,0)+(1,1)+tail

def check_sat():
    cases=[(1,[[(0,0)],[(0,1)]]),(1,[[(0,1)]]),(2,[[(0,1),(1,0)],[(1,1)]]),(2,[[(0,1)],[(0,0)]])]
    out=[]
    for n,clauses in cases:
        m=n+len(clauses);L=4*m+3;d=(L+1).bit_length()
        C=CSP();a,b=sat_gate(C,n,clauses,d);states=C.states();ds,pa=C.bfs(a,states,True)
        sat=any(all(any(x[i]==v for i,v in cl) for cl in clauses) for x in product((0,1),repeat=n))
        assert len(ds)==len(states);assert (ds[b]<=L)==sat
        lifts,N,degree=verify_force_path(C,states,pa,a,b);assert degree<=15
        out.append((m,sat,len(states),L,ds[b],lifts,N,degree))
    return out

if __name__=='__main__':
    print('Hanoi: disks,states,edges,stable distance,certified distance',check_hanoi(),flush=True)
    print('Locked: k,source states,source distance,CSP states,distance,literal ZF path checks,base order,max degree',check_locked(),flush=True)
    print('SAT: m,satisfiable,CSP states,unary cap,distance,literal ZF path checks,base order,max degree',check_sat(),flush=True)
