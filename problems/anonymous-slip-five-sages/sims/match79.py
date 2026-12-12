#!/usr/bin/env python3
"""Exact equality-matching CNF; no full histogram variables.
Mask -1 omits endpoint marks. Otherwise the 60-bit mask is exact."""
from factor105 import SV,VS,TV,PR
from itertools import permutations,combinations
import argparse

class CNF:
    def __init__(self):
        self.n=300;self.cl=[];self.ev={};self.pv={};self.t=self.var();self.add(self.t)
        for v in range(100):
            x=[self.x(v,c) for c in range(3)];self.add(*x)
            for a,b in combinations(x,2):self.add(-a,-b)
    def x(self,v,c):return 3*v+c+1
    def var(self):self.n+=1;return self.n
    def add(self,*l):self.cl.append(l)
    def eq(self,u,v):
        if u==v:return self.t
        k=tuple(sorted((u,v)))
        if k not in self.ev:
            z=self.var();self.ev[k]=z
            for c in range(3):
                a,b=self.x(u,c),self.x(v,c)
                self.add(-a,-b,z);self.add(-z,-a,b);self.add(-z,-b,a)
        return self.ev[k]
    def diff(self,a,b):
        assert len(a)==len(b)
        for p in permutations(b):self.add(*(-self.eq(u,v) for u,v in zip(a,p)))
    def peq(self,a,b):
        a,b=set(a),set(b);aa=sorted(a-b);bb=sorted(b-a);assert len(aa)==len(bb)
        if not aa:return self.t
        if len(aa)==1:return self.eq(aa[0],bb[0])
        assert len(aa)==2
        k=tuple(sorted((tuple(aa),tuple(bb))))
        if k not in self.pv:
            z=self.var();self.pv[k]=z;terms=[]
            for p in permutations(bb):
                x,y=[self.eq(u,v) for u,v in zip(aa,p)];w=self.var();terms.append(w)
                self.add(-w,x);self.add(-w,y);self.add(w,-x,-y);self.add(-w,z)
            self.add(-z,*terms)
        return self.pv[k]
    def build(self,mask):
        assert -1<=mask<1<<60
        for a,b in PR:self.diff(a,b)
        if mask==-1:return
        for j,v in enumerate(TV):
            e=[(SV[s][0],SV[s][4]) for s in VS[v]]
            z=[self.peq(e[0],a) for a in e[1:]]
            if mask>>j&1:
                for x in z:self.add(x)
                a=[tuple(u for u in SV[s][1:4] if u!=v) for s in VS[v]]
                for x,y in combinations(a,2):self.add(-self.peq(x,y))
            else:self.add(*(-x for x in z))
    def core_disjunction(self,cores):
        s=[]
        for w in cores:
            assert len(w)==100 and set(w)<=set('-012');z=self.var();s.append(z)
            for v,c in enumerate(w):
                if c!='-':self.add(-z,self.x(v,int(c)))
        assert s;self.add(*s)
    def write(self,p):
        with open(p,'w') as f:
            print('p cnf',self.n,len(self.cl),file=f)
            for c in self.cl:print(*c,0,file=f)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mask',type=int);p.add_argument('out');p.add_argument('--cores');p.add_argument('--fixed');a=p.parse_args()
    c=CNF();c.build(a.mask)
    if a.cores:c.core_disjunction([w.strip() for w in open(a.cores) if w.strip()])
    if a.fixed:
        w=a.fixed;assert len(w)==100 and set(w)<=set('-012')
        for v,x in enumerate(w):
            if x!='-':c.add(c.x(v,int(x)))
    print('MATCHING_CNF',a.mask,c.n,len(c.cl),'eq',len(c.ev),'pair',len(c.pv));c.write(a.out)
