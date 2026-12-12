#!/usr/bin/env python3
"""Exact gate for primitive rational cyclic degree-three flat products.
No external libraries. Outputs all possible K and coefficient-ratio classes
for selected prime moduli. See companion proof for necessary conditions.
"""
from itertools import combinations, product
from math import gcd
import argparse

def det_bareiss(a):
    a=[row[:] for row in a]; n=len(a); den=1; sign=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=a[i][j]*p-a[i][k]*a[k][j]
                assert v%den==0
                a[i][j]=v//den
            a[i][k]=0
        den=p
    return sign*a[-1][-1]

def factor(n):
    f={};p=2
    while p*p<=n:
        while n%p==0:f[p]=f.get(p,0)+1;n//=p
        p=3 if p==2 else p+2
    if n>1:f[n]=1
    return f

def order(p,q):
    assert gcd(p,q)==1
    k=1;v=p%q
    while v!=1:k+=1;v=v*p%q
    return k

def norm(q,s):
    d=abs(det_bareiss([[int((i-j)%q in (0,1,s)) for j in range(q)] for i in range(q)]))
    assert d>0 and d%3==0
    return d//3

def prime_bounds(q):
    assert len(factor(q))==1 and factor(q).get(q)==1
    out={}; witnesses={}
    for s in range(2,q-1+1):
        z=norm(q,s)
        for p,e in factor(z).items():
            assert p!=q
            f=order(p,q)
            assert e%f==0
            if e//f>out.get(p,0):out[p]=e//f;witnesses[p]=(s,z)
    return out,witnesses

def roots_split(p,e,q):
    r=next(pow(g,(p-1)//q,p) for g in range(2,p) if pow(g,(p-1)//q,p)!=1)
    m=p
    for _ in range(1,e):
        t=(-(pow(r,q,m*p)-1)//m)*pow((q*pow(r,q-1,p))%p,-1,p)%p
        r+=t*m;m*=p
        assert pow(r,q,m)==1
    roots=[pow(r,i,m) for i in range(q)]
    assert len(set(roots))==q
    return roots

class Field:
    def __init__(self,p,f):
        self.p=p;self.f=f;self.size=p**f
        assert f in (2,3)
        self.poly=next(c for c in product(range(p),repeat=f)
                       if c[0] and all((pow(x,f,p)+sum(c[i]*pow(x,i,p) for i in range(f)))%p for x in range(p)))
        self.zero=(0,)*f;self.one=(1,)+(0,)*(f-1)
    def add(self,a,b):return tuple((x+y)%self.p for x,y in zip(a,b))
    def neg(self,a):return tuple(-x%self.p for x in a)
    def mul(self,a,b):
        t=[0]*(2*self.f-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):t[i+j]+=x*y
        for i in range(len(t)-1,self.f-1,-1):
            for j,c in enumerate(self.poly):t[i-self.f+j]-=t[i]*c
        return tuple(v%self.p for v in t[:self.f])
    def pow(self,a,k):
        r=self.one
        while k:
            if k&1:r=self.mul(r,a)
            a=self.mul(a,a);k//=2
        return r
    def base(self,a):return a[0] if not any(a[1:]) else None

def ratios(q,p,e):
    f=order(p,q)
    if f>3:return []
    if f==1:
        m=p**e;roots=roots_split(p,e,q);ans=set()
        for u,v,w in combinations(roots,3):
            if (u+v+w)%m:continue
            a=-u*v*w%m;b=(u*v+u*w+v*w)%m
            if gcd(a*b,m)==1:ans.add((a,b))
        return sorted(ans)
    assert e==1,(q,p,e)
    F=Field(p,f)
    r=next(F.pow(g,(F.size-1)//q) for g in product(range(p),repeat=f) if g!=F.zero and F.pow(g,(F.size-1)//q)!=F.one)
    roots=[F.pow(r,i) for i in range(q)]
    assert len(set(roots))==q
    ans=set()
    for u,v,w in combinations(roots,3):
        if F.add(F.add(u,v),w)!=F.zero:continue
        a=F.base(F.neg(F.mul(F.mul(u,v),w)))
        b=F.base(F.add(F.add(F.mul(u,v),F.mul(u,w)),F.mul(v,w)))
        if a and b:ans.add((a,b))
    return sorted(ans)

def crt(x,m,y,n):
    return (x+m*((y-x)*pow(m,-1,n)%n))%(m*n)

def gate(q):
    bounds,witness=prime_bounds(q)
    print('# q',q,'norm bounds',sorted(bounds.items()),'witnesses',witness,flush=True)
    gates=[(1,0,0)]
    for p,e in sorted(bounds.items()):
        new=[]
        for k in range(1,e+1):
            rs=ratios(q,p,k)
            print('# p',p,'exponent',k,'ratios',len(rs),flush=True)
            for a,b in rs:new.append((p**k,a,b))
        gates += [(m*n,crt(a,m,c,n),crt(b,m,d,n)) for m,a,b in gates for n,c,d in new]
    for k,a,b in sorted(gates):
        if k>=4:print(q,k,a,b)
    print('# classes',sum(k>=4 for k,a,b in gates),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('q',nargs='*',type=int,default=[11,13,17,19,23]);args=p.parse_args()
    for q in args.q:gate(q)
