#!/usr/bin/env python3
"""Independent exact two-coordinate unary-count SAT model for the five-sage geometry."""
from factor105 import P,V,SV,VS,TV,FF,PR
from itertools import combinations,permutations
from pathlib import Path
import argparse
class CNF:
    def __init__(self):
        self.n=300; self.cl=[];self.cache={};self.hcache={};self.ecache={};self.dc={}
        for v in range(100):
            X=[self.x(v,c) for c in range(3)];self.add(*X)
            for a,b in combinations(X,2):self.add(-a,-b)
    def x(self,v,c):return 3*v+c+1
    def var(self):self.n+=1;return self.n
    def add(self,*l):self.cl.append(l)
    def thr(self,vs):
        key=tuple(sorted(vs))
        if key in self.cache:return self.cache[key]
        n=len(key);out=[]
        for c in range(2):
            X=[self.x(v,c) for v in key];T=[self.var() for k in range(n)];out+=T
            for k,t in enumerate(T,1):
                for sub in combinations(X,k):self.add(t,*(-z for z in sub))
                for sub in combinations(X,n-k+1):self.add(-t,*sub)
                if k>1:self.add(-t,T[k-2])
        self.cache[key]=out;return out
    def diff(self,a,b):
        key=tuple(sorted((a,b)))
        if a==b:return 0
        if key not in self.dc:
            z=self.var();self.dc[key]=z
            self.add(-z,a,b);self.add(-z,-a,-b);self.add(z,-a,b);self.add(z,a,-b)
        return self.dc[key]
    def neq(self,a,b):self.add(*(self.diff(x,y) for x,y in zip(self.thr(a),self.thr(b)) if x!=y))
    def equal(self,a,b):
        for x,y in zip(self.thr(a),self.thr(b)):
            if x!=y:self.add(-x,y);self.add(x,-y)
    def hist(self,vs):
        key=tuple(sorted(vs))
        if key in self.hcache:return self.hcache[key]
        n=len(key);T=self.thr(key);H={}
        for i in range(n+1):
            for j in range(n-i+1):
                z=self.var(); H[i,j]=z
                lit=[]
                for c,k in enumerate((i,j)):
                    if k>0:lit.append(T[c*n+k-1])
                    if k<n:lit.append(-T[c*n+k])
                for l in lit:self.add(-z,l)
                self.add(z,*(-l for l in lit))
        self.add(*H.values());self.hcache[key]=H;return H
    def eq(self,u,v):
        k=tuple(sorted((u,v)))
        if k not in self.ecache:
            z=self.var();self.ecache[k]=z
            for c in range(3):
                a,b=self.x(u,c),self.x(v,c);self.add(-a,-b,z);self.add(-z,-a,b);self.add(-z,-b,a)
        return self.ecache[k]
    def build(self,mask=20,mode='hybrid'):
        for (s,t),(a,b) in zip(FF,PR):
            if mode in ('private','private-hybrid'):self.neq(a,b)
            else:self.neq(SV[s],SV[t])
            if mode in ('hybrid','private-hybrid','hist'):
                h,g=self.hist(SV[s]),self.hist(SV[t])
                for k,z in h.items():self.add(-z,-g[k])
            if mode in ('hybrid','private-hybrid','match'):
                for p in permutations(b):self.add(*(-self.eq(u,v) for u,v in zip(a,p)))
        for j,v in enumerate(TV):
            e=[(SV[s][0],SV[s][4]) for s in VS[v]]
            if mask>>j&1:
                for b in e[1:]: self.equal(e[0],b)
                a=[tuple(u for u in SV[s][1:4] if u!=v) for s in VS[v]]
                for x,y in combinations(a,2):self.neq(x,y)
            else:
                d=[]
                for b in e[1:]:
                    d.extend(self.diff(x,y) for x,y in zip(self.thr(e[0]),self.thr(b)) if x!=y)
                self.add(*sorted(set(d)))
    def cores(self,words):
        selectors=[]
        for w in words:
            assert len(w)==100 and set(w)<=set('-012');z=self.var();selectors.append(z)
            for v,c in enumerate(w):
                if c!='-':self.add(-z,self.x(v,int(c)))
        self.add(*selectors)
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.cl),file=f)
            for l in self.cl:print(*l,0,file=f)
def validate(mask,w):
    assert len(w)==100 and set(w)<=set('012')
    H=[tuple(sum(w[v]==str(c) for v in ss) for c in range(3)) for ss in SV]
    assert all(H[s]!=H[t] for s,t in FF)
    got=sum(1<<j for j,v in enumerate(TV) if len({tuple(sorted((w[SV[s][0]],w[SV[s][4]]))) for s in VS[v]})==1)
    assert got==mask
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('out');p.add_argument('--mask',type=int,default=20);p.add_argument('--mode',choices=['pure','private','hybrid','private-hybrid','hist','match'],default='hybrid');p.add_argument('--cores');p.add_argument('--fixed');a=p.parse_args()
    q=CNF();q.build(a.mask,a.mode)
    if a.cores:q.cores([s.split()[-1] for s in Path(a.cores).read_text().splitlines() if s.strip()])
    if a.fixed:
        for v,c in enumerate(a.fixed):
            if c!='-':q.add(q.x(v,int(c)))
    q.write(a.out);print('CNF',a.mask,a.mode,q.n,len(q.cl),flush=True)
