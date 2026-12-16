#!/usr/bin/env python3
"""Rank-two modular Jordan counts and exact chart diagnostics."""
import math
import numpy as np
import dual_modular_chart74 as chart
from dual_modular_chart74 import rank_mod

def weights(p,caps):
    W={0}; z=1
    for a in caps:
        W={w+z*b for w in W for b in range(a+1)};z*=p
    return W

def digits(p,f,j):
    ds=[]
    for _ in range(f):ds.append(j%p);j//=p
    assert j==0
    return ds

def projective_rank(q,W):
    m=max(W)
    rho=lambda w:0 if w==0 else 1+(w-1)%(q-1)
    return len({rho(w) for w in W})+int(m>q-1 and m-q+1 in W)

def rank1(p,f,kind,d=0):
    q=p**f
    if kind=='S':
        if p==2:return 2+2*3**f
        return 2*sum(projective_rank(q,weights(p,[2*x for x in digits(p,f,j)])) for j in range(q))
    if kind=='O':
        if d==1:return 2+2*(p*(p+1)//2)**f
        return 2*sum(projective_rank(q,weights(p,[x+y for x,y in zip(digits(p,f,j),digits(p,f,k))])) for j in range(q) for k in range(q))
    assert kind=='H' and f%2==0
    e=f//2;r=p**e
    if d==0:return 2+2*(p*(p+1)*(2*p+1)//6)**e
    return 2*sum(projective_rank(q,weights(p,[x+y for x,y in zip(digits(p,e,j)*2,digits(p,f,k))])) for j in range(r) for k in range(q))

def rank2(p,f,kind,d=0):
    if kind=='S' and p>2:return ((p*p+1)//2)**f+1
    if (kind=='S' and p==2) or (kind=='O' and d==1) or (kind=='H' and d==0):return 3
    if p==2 and kind=='O':return 1+6**f
    if p==2 and kind=='H':return 1+18**(f//2)
    return None

def jordan(p,f,kind,d=0):
    q=p**f; E=q if kind=='S' else q**d if kind=='O' else p**(f//2)*q**d
    n=(1+E)*(1+E*q)
    a,b=rank1(p,f,kind,d),rank2(p,f,kind,d)
    if b is None:return None
    r=[n,a,b,2,1,0,0]
    return [r[k-1]-2*r[k]+r[k+1] for k in range(1,6)]

class F9:
    q=9;p=3
    def __init__(self,q):assert q==9
    def add(self,a,b):return (a%3+b%3)%3+3*((a//3+b//3)%3)
    def neg(self,a):return (-a%3)+3*(-(a//3)%3)
    def mul(self,a,b):
        x,y=a%3,a//3;u,v=b%3,b//3
        return (x*u-y*v)%3+3*((x*v+y*u)%3)
    def conj(self,a):return a%3+3*(-(a//3)%3)
    def sum(self,xs):
        s=0
        for x in xs:s=self.add(s,x)
        return s
    def dot(self,a,b):return self.sum(self.mul(x,y) for x,y in zip(a,b))

def literal(p,f,kind,d):
    q=p**f; old=chart.Field
    if q==9:chart.Field=F9
    try:F,ls,R=chart.graph(q,2,kind,d)
    finally:chart.Field=old
    A=R+R.T; M=A[ls==1,:][:,ls!=1].toarray()%p
    a=2*rank_mod(M,p); assert a==rank1(p,f,kind,d),(p,f,kind,d,a,rank1(p,f,kind,d))
    b=rank2(p,f,kind,d)
    if b is not None and len(ls)<=1200:
        K=(A@A).toarray()%p
        assert rank_mod(K,p)==b,(p,f,kind,d,rank_mod(K,p),b)
    J=jordan(p,f,kind,d)
    if J is not None:assert min(J)>=0 and sum((k+1)*v for k,v in enumerate(J))==len(ls)
    print('PASS literal',p,f,kind,d,'N',len(ls),'r1',a,'r2',b,'Jordan',J,flush=True)

def homogeneous(d):return [(a,b,d-a-b) for a in range(d+1) for b in range(d-a+1)]
def quadratic_rank(p):
    h=(p-1)//2;d=2*h
    P={(k,2*(h-k),k):(-1)**k*math.comb(h,k)%p for k in range(h+1)}
    rs=[]
    for k in range(d+1):
        U,V=homogeneous(k),homogeneous(d-k)
        M=np.array([[P.get(tuple(x+y for x,y in zip(u,v)),0)*math.prod(math.comb(x+y,x) for x,y in zip(u,v))%p for v in V] for u in U],dtype=np.int64)
        rs.append(rank_mod(M,p))
    assert rs==[2*min(k,d-k)+1 for k in range(d+1)]
    print('PASS harmonic catalecticants',p,rs,flush=True)

if __name__=='__main__':
    for args in [(2,1,'S',0),(2,2,'S',0),(3,1,'S',0),(5,1,'S',0),(3,2,'S',0),
                 (2,1,'O',1),(3,1,'O',1),(5,1,'O',1),(3,2,'O',1),
                 (2,1,'O',2),(2,2,'O',2),(3,1,'O',2),
                 (2,2,'H',0),(3,2,'H',0),(2,2,'H',1),(3,2,'H',1)]:literal(*args)
    for p in (3,5,7,11,13,17,19,23,29,31):quadratic_rank(p)
