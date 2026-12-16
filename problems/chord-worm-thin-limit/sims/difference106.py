#!/usr/bin/env python3
"""Exact necessary difference-body LP. Standard-library certificate replay."""
from fractions import Fraction as F
from math import isqrt
import json, sys
from sharp_pair106 import R2
Q=10**13

def sqrtlo(x):
    assert x>=0
    return F(isqrt((x.numerator*Q*Q)//x.denominator),Q)

class Model:
    def __init__(self,N,T,W):
        self.N=N;self.T=T;self.W=W;self.ts=[F(i,N) for i in range(N+1)]+[W]
        self.m=len(self.ts);self.a=2*self.m;self.b=self.a+1;self.eta=self.a+2;self.dim=self.eta+1
        self.bounds=[(F(-1),F(1))]*(2*self.m)+[(F(1),F(3)),(F(3,2),F(3)),(F(0),F(1000))]
        self.rows=[]
        def add(d,b=0): self.add(d,F(b))
        for i,t in enumerate(self.ts):
            add({i:1,self.m+i:1})
            add({self.a:1,self.m+i:-1},t)
            add({self.a:1,i:-1},-t)
            add({self.b:1,i:-3},t)
            add({self.b:1,self.m+i:-3},-t)
            if t<=1:
                add({i:1},min(t+1,(1-t)/3))
                add({self.m+i:1},min(1-t,(1+t)/3))
                g=min(F(1),sqrtlo(2*(1-t)))
                add({i:1,self.m+i:1},g)
            d=W-1
            if t>=1-d:
                add({i:1,self.m+i:1},(W-t)*sqrtlo(1/(2*d)))
        add({0:1,self.m:-1});add({0:-1,self.m:1})
        add({0:1,self.m:1,1:-1,self.m+1:-1})
        for k in (0,self.m):
            for i in range(1,self.m-1):
                a=self.ts[i]-self.ts[i-1];b=self.ts[i+1]-self.ts[i]
                add({k+i:a+b,k+i-1:-b,k+i+1:-a})
        add({self.a:-1,self.b:-1},-8*T)
        h=[self.ts[1]-self.ts[0]]+[self.ts[i+1]-self.ts[i-1] for i in range(1,self.m-1)]+[self.ts[-1]-self.ts[-2]]
        for b0 in [F(3,2)+F(i,100) for i in range(0,51)]:
            d={i:-h[i%self.m] for i in range(2*self.m)}
            d[self.b]=4*T-b0
            add(d,-(2*T+b0*b0/2))
        for i in range(1,N+1):
            r=self.ts[i]; U=min(F(1,2),1-r)
            for j in range(i,N+1):
                s=self.ts[j]; V=min(F(1,2),1-s)
                R=sqrtlo(R2(r,s))
                S=sqrtlo(U/(2*r*r)+V/(2*s*s)+min(U,V)/(r*s))
                d1=self.B(i,j);d2=self.B(j,i)
                add(d1,S)
                if i!=j:
                    add(d2,S);add(self.sumrows(d1,d2),R+S)
                else:
                    add(d1,R)
        self.base=len(self.rows)
    def add(self,d,b):
        d={k:F(v) for k,v in d.items() if v}
        d[self.eta]=F(1)
        self.rows.append((d,F(b)))
    def B(self,i,j): return {i:1/self.ts[i],self.m+j:1/self.ts[j]}
    @staticmethod
    def sumrows(a,b):
        d=a.copy()
        for k,v in b.items():d[k]=d.get(k,0)+v
        return d
    def witness(self,w,sign):
        assert len(w)==self.N
        g=[F(x) for x in w];N=self.N
        assert sum(g)==0 and sum(x*x for x in g)<=N
        assert all(g[i]>=g[i+1] for i in range(N-1))
        f=[F(0)]
        for x in g:f.append(f[-1]+x/N)
        assert f[-1]==0
        if sign: f=f[::-1]
        knots={N}
        for i in range(1,N):
            if g[i-1]!=g[i]:knots.update([i,N-i])
        for i in sorted(knots):
            for j in sorted(knots):
                self.add(self.B(i,j), f[i]/self.ts[i]+f[N-j]/self.ts[j])
    def dual(self,weights):
        res=[F(0)]*self.dim;res[self.eta]=1
        out=F(0);prev=-1
        for k,n in weights:
            assert prev<k<len(self.rows) and n>0 and isinstance(n,int);prev=k
            d,b=self.rows[k];w=F(n,Q);out+=w*b
            for j,v in d.items():res[j]-=w*v
        return out+sum(min(c*l,c*u) for c,(l,u) in zip(res,self.bounds))

def replay(cert):
    N=cert['N'];T=F(cert['T']);W=F(cert['W'])
    assert N>=2 and 0<T<=F(3,8) and 1<W<=F(3,2)
    m=Model(N,T,W)
    def walk(node):
        if 'dual' in node:
            assert set(node)=={'dual'}
            b=m.dual(node['dual']);assert b>0,(b,N,T,W)
            return 1,0,b
        assert set(node)=={'w','plus','minus'}
        w=node['w'];old=len(m.rows);ret=[]
        for sign,key in enumerate(('plus','minus')):
            m.witness(w,sign);ret.append(walk(node[key]));del m.rows[old:]
        return sum(x[0] for x in ret),1+sum(x[1] for x in ret),min(x[2] for x in ret)
    leaves,branches,lower=walk(cert['tree'])
    print('PASS',N,T,W,'leaves',leaves,'branches',branches,'minimum eta',lower,float(lower))
    return leaves,branches,lower

if __name__=='__main__':
    for p in sys.argv[1:]:
        with open(p) as f: replay(json.load(f))
