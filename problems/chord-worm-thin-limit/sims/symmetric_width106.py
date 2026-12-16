#!/usr/bin/env python3
"""Exact replay of central-zigzag mixed-area strengthening of difference106.py."""
from fractions import Fraction as F
import json,sys,bisect
from difference106 import Model as Base

class Model(Base):
    def at(self,x):
        # Lower affine bound for actual upper ordinate at x, by sampled chord.
        n=self.m if x<0 else 0;x=abs(x)
        k=bisect.bisect_left(self.ts,x)
        assert k<self.m
        if self.ts[k]==x:return {n+k:F(1)}
        assert k>0
        l=(x-self.ts[k-1])/(self.ts[k]-self.ts[k-1])
        return {n+k-1:1-l,n+k:l}
    def sym_rows(self,t,h,sign):
        assert 0<t<F(1,2) and h>0 and 2*h*h<=t*(1-2*t)
        if sign:h=-h
        rs=sorted(set(self.ts)|{s*(1-t)/t for s in self.ts if s*(1-t)/t<=self.W})
        for r in rs:
            s=t*r/(1-t)
            if s>self.W:continue
            for u,v in ((-r,s),(r,-s)):
                d={i:-t*c for i,c in self.at(u).items()}
                for i,c in self.at(v).items():d[i]=d.get(i,0)-(1-t)*c
                yield d,-2*self.T-h*(u-v)
    def sym(self,t,h,sign):
        for d,b in self.sym_rows(t,h,sign):self.add(d,b)

def replay(cert):
    N=cert['N'];T=F(cert['T']);W=F(cert['W']);m=Model(N,T,W)
    def walk(node):
        if 'dual' in node:
            b=m.dual(node['dual']);assert b>0,(b,N,T,W)
            return 1,0,0,b
        old=len(m.rows);ret=[]
        for sign,key in enumerate(('plus','minus')):
            if 'sym' in node:m.sym(*map(F,node['sym']),sign)
            else:m.witness(node['w'],sign)
            ret.append(walk(node[key]));del m.rows[old:]
        return sum(x[0] for x in ret),1+sum(x[1] for x in ret),int('sym'in node)+sum(x[2] for x in ret),min(x[3] for x in ret)
    leaves,branches,syms,lower=walk(cert['tree'])
    print('PASS',N,T,W,'leaves',leaves,'branches',branches,'symmetric',syms,'min',lower,float(lower))
    return leaves,branches,syms,lower

if __name__=='__main__':
    for p in sys.argv[1:]:replay(json.load(open(p)))
