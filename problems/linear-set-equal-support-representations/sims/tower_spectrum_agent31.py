#!/usr/bin/env python3
"""Literal finite-field check of trace-extension spectrum; numpy, sympy.

The field is constructed independently by polynomial arithmetic. Direct
slope multiplicities are compared to the recursive spectrum formula.
"""
from collections import Counter
from math import prod
from random import Random
import numpy as np
from sympy import factorint
from sympy.polys.galoistools import gf_irreducible_p
from sympy.polys.domains import ZZ

class Field:
    def __init__(self,p,D):
        self.p,self.D,self.size=p,D,p**D
        rng=Random(3112026+p*100+D)
        while True:
            poly=[rng.randrange(1,p)]+[rng.randrange(p) for _ in range(D-1)]+[1]
            if gf_irreducible_p(poly[::-1],p,ZZ): break
        self.poly=poly
        self.negpoly=[-a%p for a in poly[:-1]]
        reduction=sum(x*p**i for i,x in enumerate(self.negpoly))
        def mul(a,b):
            if p==2:
                c=0
                while b:
                    if b&1:c^=a
                    b>>=1
                    a<<=1
                    if a&self.size:a^=self.size|reduction
                return c
            c=0
            while b:
                z=b%p;b//=p
                if z:c=self.scalar_add(c,self.scalar_scale(a,z))
                top=a//(p**(D-1));a=(a*p)%self.size
                if top:
                    a=self.scalar_add(a,self.scalar_scale(reduction,top))
            return c
        def power(a,e):
            r=1
            while e:
                if e&1:r=mul(r,a)
                e//=2
                if e:a=mul(a,a)
            return r
        order=self.size-1
        factors=list(factorint(order))
        g=next(a for a in range(2,self.size) if all(power(a,order//ell)!=1 for ell in factors))
        exp=np.empty(order,dtype=np.int64);log=np.full(self.size,-1,dtype=np.int64)
        a=1
        for i in range(order):
            exp[i]=a;log[a]=i;a=mul(a,g)
        assert a==1 and np.all(log[1:]>=0)
        self.exp,self.log=exp,log
    def scalar_add(self,a,b):
        if self.p==2:return a^b
        p=self.p; c=0;k=1
        while a or b:
            c+=((a+b)%p)*k;a//=p;b//=p;k*=p
        return c
    def scalar_scale(self,a,z):
        if self.p==2:return a*z
        p=self.p;c=0;k=1
        while a:
            c+=((a%p*z)%p)*k;a//=p;k*=p
        return c
    def add(self,a,b):
        if self.p==2:return np.bitwise_xor(a,b)
        a,b=np.asarray(a),np.asarray(b);c=np.zeros(np.broadcast_shapes(a.shape,b.shape),dtype=np.int64);k=1
        for _ in range(self.D):
            c+=((a%self.p+b%self.p)%self.p)*k;a=a//self.p;b=b//self.p;k*=self.p
        return c
    def neg(self,a):
        if self.p==2:return a
        a=np.asarray(a);c=np.zeros_like(a);k=1
        for _ in range(self.D):
            c+=(-a%self.p)*k;a=a//self.p;k*=self.p
        return c
    def mul(self,a,b):
        return np.where((a!=0)&(b!=0),self.exp[(self.log[a]+self.log[b])%(self.size-1)],0)
    def pow(self,a,e):
        return np.where(a!=0,self.exp[(self.log[a]*e)%(self.size-1)],0)
    def div(self,a,b):
        assert np.all(b!=0)
        return np.where(a!=0,self.exp[(self.log[a]-self.log[b])%(self.size-1)],0)
    def trace(self,a,Q,b):
        z=np.zeros_like(a)
        for _ in range(b):z=self.add(z,a);a=self.pow(a,Q)
        return z

def weights(slopes,q):
    out={}
    for u,c in Counter(map(int,slopes)).items():
        w=0;c+=1
        while c%q==0:c//=q;w+=1
        assert c==1 and w>0
        out[u]=w
    return out

def histogram(w):return Counter(w.values())

def check(p,f,d,b,sign,lower=None,random_map=False):
    q=p**f;Q=q**d;K=Q**b;F=Field(p,f*d*b)
    sigma=Q**(1 if sign==1 else b-1)
    nonzero=np.arange(1,K,dtype=np.int64)
    E=np.concatenate(([0],F.exp[::(K-1)//(Q-1)]))
    assert len(E)==Q and np.array_equal(F.pow(E,Q),E)
    # Lower map either a cyclic tower on E or an arbitrary linearized polynomial.
    exps=[]
    if lower is not None:
        ratios,steps=lower;assert prod(ratios)==d
        a=1
        for ratio,s in zip(ratios,steps):
            exps.extend(range(s*a,d,ratio*a));a*=ratio
        terms=[(1,e) for e in exps]
    elif random_map:
        rng=Random(3131+p+f+d+b)
        terms=[(int(rng.choice(E)),j) for j in range(d)]
    else:terms=[]
    def fun(x):
        y=np.zeros_like(x)
        for c,e in terms:y=F.add(y,F.mul(c,F.pow(x,q**e)))
        return y
    ew=weights(F.div(fun(E[1:]),E[1:]),q)
    # Ground truth from every nonzero vector, no use of spectral formula.
    literal=weights(F.div(F.add(F.pow(nonzero,sigma),fun(F.trace(nonzero,Q,b))),nonzero),q)
    M=(Q**(b-1)-1)//(Q-1);U=(K-1)//(Q-1)
    reps=F.exp[:U];u=F.div(F.pow(reps,sigma),reps)
    A=set(map(int,u[F.trace(reps,Q,b)==0]));B=set(map(int,u[F.trace(F.div(1,reps),Q,b)==0]))
    assert len(A)==len(B)==M
    # Every v with (sigma-u)v=1 gives a root at u; count the fibres directly.
    v=nonzero;uv=F.div(F.add(F.pow(v,sigma),F.neg(1)),v);cv=F.neg(F.trace(v,Q,b))
    Jmap={};N=Counter()
    normone=F.pow(uv,U)==1
    for u0,c in zip(uv[normone],cv[normone]):
        u0,c=int(u0),int(c)
        assert u0 in B
        if u0 in A:
            if u0 in Jmap:assert Jmap[u0]==c
            Jmap[u0]=c
    assert set(Jmap)==A&B
    J=Counter(Jmap.values())
    for c in cv[~normone]:N[int(c)]+=1
    j=sum(J.values());L=Q**(b-1)-M+j
    pred=Counter({w:n*L for w,n in histogram(ew).items()})
    pred[d]+=2*(M-j)
    for c,jc in J.items():
        w=ew.get(int(F.div(1,c)),0) if c else 0
        pred[d+w]+=jc
        if w:pred[w]-=Q*jc
    pred=+pred
    assert pred==histogram(literal),(p,f,d,b,sign,pred,histogram(literal))
    for c in E:assert N[int(c)]==L-int(c==0)-Q*J[int(c)]
    AB=A&B;AX=B^A
    for u0,w in literal.items():
        if u0 in AB:
            c=Jmap[u0];assert w==d+(ew.get(int(F.div(1,c)),0) if c else 0)
        elif u0 in AX:assert w==d
    assert sum(pred.values())>=(len(ew)-1)*Q**(b-1)+1
    if b==3:
        expect=Counter()
        if p==3:expect[0]=1
        elif Q%3==1:
            for z in [int(F.exp[(K-1)//3]),int(F.exp[2*(K-1)//3])]:
                expect[int(F.div(3%p,F.add(z,F.neg(1))))]+=1
        assert J==expect,(J,expect)
    print(f'q={q}, d={d}, b={b}, sign={sign}, lower={lower}, arbitrary={random_map}: |J|={j}, weights={sorted(pred.items())}, PASS',flush=True)

if __name__=='__main__':
    cases=[(2,1,3,3,1,((3,),(1,)),False),(2,1,3,3,-1,((3,),(2,)),False),
    (2,1,4,3,1,((4,),(1,)),False),(2,1,3,4,-1,((3,),(1,)),False),
    (2,1,3,5,1,((3,),(1,)),False),(2,1,3,6,1,((3,),(1,)),False),
    (3,1,3,3,1,((3,),(1,)),False),(2,2,3,3,-1,((3,),(2,)),False),
    (3,1,2,3,1,None,True),(2,1,3,4,1,None,True),(2,1,3,3,1,None,False)]
    for case in cases:check(*case)
    print(f'TOTAL: {len(cases)} independent literal slope-distribution checks, PASS')
