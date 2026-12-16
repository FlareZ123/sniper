#!/usr/bin/env python3
"""Exact GF(2) certificates, Fernando--Kousik Q6.5, odd degrees 5 and 7."""
from collections import defaultdict
import sys

def require(b,msg):
    if not b: raise ValueError(msg)
def xoradd(S,v):
    if v in S: S.remove(v)
    else: S.add(v)
def add(*vs): return tuple(map(sum,zip(*vs)))
def scale(v,n): return tuple(n*x for x in v)
def unit(e,j): return tuple(int(i==j) for i in range(e))
def rot(v,a=1): return v[-a:]+v[:-a] if a else v
def monos(e):
    u=[unit(e,j) for j in range(e)]
    a=add(u[2],scale(u[1],-2)); b=add(u[3],scale(u[2],-2))
    M={u[0]}
    for j in range(1,e-1,2):
        for v in (add(scale(u[j],2),a),add(u[j],u[0],a),
                  add(scale(u[j],2),b),add(u[j],u[1],b)):
            xoradd(M,v)
    for v in (add(scale(u[0],2),b),add(u[0],u[1],b)): xoradd(M,v)
    require(all(sum(v)==1 and min(v)>=-2 and max(v)<=3 for v in M),'monomial bounds')
    return M
def conv(M,N):
    S=set()
    for m in M:
        for n in N: xoradd(S,add(m,n))
    return S
def support(e,I,trace):
    M=monos(e); S={(0,)*e}
    for b in I: S=conv(S,{rot(m,b) for m in M})
    if trace: S=conv(S,{unit(e,j) for j in range(e)})
    require(all(sum(m)==len(I)+trace and min(m)>=-4 and max(m)<=7 for m in S),'column bounds')
    return S
def parity(v): return sum((x&1)<<j for j,x in enumerate(v))
def by_parity(M):
    D=defaultdict(list)
    for m in sorted(M): D[parity(m)].append(m)
    return D
def edges(c,D): return [tuple((a+b)//2 for a,b in zip(c,m)) for m in D.get(parity(c),())]
def xorput(D,k,v):
    x=D.get(k,0)^v
    if x: D[k]=x
    elif k in D: del D[k]
def forward(D,M,cache):
    E={}
    for c,V in D.items():
        if c not in cache: cache[c]=edges(c,M)
        for d in cache[c]: xorput(E,d,V)
    return E
def boundaries(M,w):
    e=len(next(iter(M)))
    lo=[min(m[j] for m in M) for j in range(e)]
    hi=[max(m[j] for m in M) for j in range(e)]
    sl=[0]*(e+1); sh=[0]*(e+1)
    for j in range(e-1,-1,-1): sl[j]=sl[j+1]+lo[j];sh[j]=sh[j+1]+hi[j]
    def rec(j,left,v):
        if j==e:
            if left==0: yield v
            return
        for x in range(max(lo[j],left-sh[j+1]),min(hi[j],left-sl[j+1])+1):
            yield from rec(j+1,left-x,v+(x,))
    return rec(0,w,())
class Cert:
    def __init__(self,e,I,prefixes,trace,prune=0):
        masks=set([I]+[J for seq in prefixes for J in seq]); maps={J:by_parity(support(e,J,trace)) for J in masks};cache={J:{} for J in masks}
        M=support(e,I,trace); V=set(boundaries(M,len(I)+trace))
        for _ in range(prune): V={d for c in V for d in edges(c,maps[I])}
        V=sorted(V); init={rot(v):1<<i for i,v in enumerate(V)}
        D={}
        for seq in prefixes:
            F=init
            for J in seq: F=forward(F,maps[J],cache[J])
            for c,m in F.items(): xorput(D,c,m)
        S=set(V)|set(D); todo=list(S); E={}
        while todo:
            c=todo.pop();ds=edges(c,maps[I]);E[c]=ds
            for d in ds:
                if d not in S: S.add(d);todo.append(d)
        states=sorted(S);idx={v:i for i,v in enumerate(states)}
        self.E=[[idx[d] for d in E[c]] for c in states]
        self.F=[0]*len(S)
        for i,v in enumerate(V): self.F[idx[v]]=1<<i
        self.P=[(idx[c],V) for c,V in D.items()]
        print('trace',trace,'boundary',len(V),'states',len(S),'edges',sum(map(len,self.E)),'functional',len(self.P),flush=True)
    def next(self,F):
        new=[0]*len(F)
        for i,ds in enumerate(self.E):
            v=0
            for d in ds: v^=F[d]
            new[i]=v
        return new
    def advance(self,n=1):
        for _ in range(n): self.F=self.next(self.F)
    def value(self):
        return sum((self.F[i]&m).bit_count() for i,m in self.P)&1
    def annihilates(self,P):
        R=[0]*len(self.F);F=self.F
        for j in range(P.bit_length()):
            if P>>j&1: R=[a^b for a,b in zip(R,F)]
            if j+1<P.bit_length(): F=self.next(F)
        return not any(R)
def prem(a,b):
    while a and a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a
P5=[((0,1),(0,2)),((0,1),(0,3)),((0,1),(1,2)),((0,1),(1,3)),((0,1),(2,3)),((0,2),(0,1)),((0,2),(0,2)),((0,2),(1,3)),((0,2),(2,3)),((0,3),(0,1)),((0,3),(1,2)),((0,3),(2,3)),((1,3),(0,2)),((1,3),(1,2))]
P7=[((0,2),(2,3))]
CASES={5:(P5,0x7fbc7a5928c800,0xd2cafa4ab0a53d80000),7:(P7,0xdeb726e1eb6520000,0xa22579e051cb7ea841f3e0000000)}
def verify(e):
    prefixes,p0,p1=CASES[e]
    require(all(len(seq)==2 and all(len(J)==2 and len(set(J))==2 and all(0<=j<e-1 for j in J) for J in seq) for seq in prefixes),'valid exponents')
    A=Cert(e,(0,1),prefixes,0); B=Cert(e,(0,1),prefixes,1)
    A.advance(5); B.advance(5)
    require(A.annihilates(p0),'first vector annihilator'); require(B.annihilates(p1),'second vector annihilator')
    require(prem(p1,p0)==0 and prem(p1,3)==0,'common annihilator')
    for t in range(p1.bit_length()-1):
        require(A.value()^B.value()==1,('moment',e,t+7))
        A.advance();B.advance()
    print('PASS e',e,'all k>=7; recurrence degree',p1.bit_length()-1,flush=True)
if __name__=='__main__':
    for e in map(int,sys.argv[1:] or ['5','7']): verify(e)
