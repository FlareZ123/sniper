#!/usr/bin/env python3
"""Exact scalar-unit invariant factors in O_(2^c)/(pi^D).
Computes with integer pi-basis polynomial vectors modulo 2^M, M*d>=D.
No external algebra library required.
"""
from math import comb
import argparse
from collections import Counter

class Cyclotomic:
    def __init__(self,c,D):
        self.c=c;self.d=d=2**(c-1);self.D=D
        self.f=[(-1)**i*comb(d,i) for i in range(d)];self.f[0]+=1
        self.mod=2**((D+d-1)//d)
        self.one=(1,)+(0,)*(d-1);self.pi=(0,1)+(0,)*(d-2)
    def add(self,a,b):return tuple((x+y)%self.mod for x,y in zip(a,b))
    def sub(self,a,b):return tuple((x-y)%self.mod for x,y in zip(a,b))
    def mul(self,a,b):
        d=self.d;r=[0]*(2*d-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):r[i+j]=(r[i+j]+x*y)%self.mod
        for k in range(2*d-2,d-1,-1):
            x=r[k]
            if x:
                for j,y in enumerate(self.f):r[k-d+j]=(r[k-d+j]-x*y)%self.mod
        return tuple(r[:d])
    def val(self,a):
        # Compute on any integral lift. Modulus 2^M is inside (pi^D).
        a=list(a)
        for k in range(self.D):
            if a[0]%2:return k
            h=a[0]//2
            a=[(a[i+1] if i+1<self.d else 0)-h*(self.f[i+1] if i+1<self.d else 1) for i in range(self.d)]
        return self.D
    def power(self,a,k):
        z=self.one
        while k:
            if k&1:z=self.mul(z,a)
            a=self.mul(a,a);k//=2
        return z
    def power_values(self,u):
        out=[]
        while True:
            v=self.val(self.sub(u,self.one))
            if v>=self.D:return out
            out.append(v);u=self.mul(u,u)
            assert len(out)<=self.D
    def direct_all(self):
        # All 2^(D-1) principal units represented by unique pi-adic digits.
        ps=[self.power(self.pi,k) for k in range(1,self.D)]
        units=[self.one]
        for p in ps:units += [self.add(u,p) for u in units]
        cnt=Counter(len(self.power_values(u)) for u in units)
        # log2 |K[2^j]|; second differences recover multiplicity of cyclic factors.
        logs=[];s=0
        for j in range(max(cnt)+2):
            s+=cnt[j];assert s&(s-1)==0;logs.append(s.bit_length()-1)
        return sorted(j for j in range(1,len(logs)-1) for _ in range(2*logs[j]-logs[j-1]-logs[j+1]))

def prediction(c,D):
    d=2**(c-1);out=[]
    root=[2**i for i in range(c) if 2**i<D];out.append(root)
    for k in range(3,2*d,2):
        a=k;vs=[]
        while a<D:
            vs.append(a);a=2*a if a<d else a+d
        out.append(vs)
    out.append(list(range(2*d,D,d)))
    return out

def formula(c,D):return sorted(len(x) for x in prediction(c,D) if x)

def check(c,D,direct=False):
    R=Cyclotomic(c,D);d=R.d
    gs=[R.sub(R.one,R.pi)]+[R.add(R.one,R.power(R.pi,k)) for k in list(range(3,2*d,2))+[2*d]]
    got=[R.power_values(g) for g in gs];want=prediction(c,D)
    assert got==want,(c,D,got,want)
    assert sorted(v for seq in got for v in seq)==list(range(1,D))
    if direct:assert R.direct_all()==formula(c,D),(c,D,R.direct_all(),formula(c,D))
    return len(gs),sum(map(len,got))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--check',action='store_true');p.add_argument('--c',type=int,default=4);p.add_argument('--D',type=int,default=41);args=p.parse_args()
    if args.check:
        cnt=Counter()
        for c in range(3,7):
            d=2**(c-1)
            Ds=sorted(set([d+1,2*d,2*d+1,(c-1)*d+2,(c+1)*d,(c+1)*d+1,(c+2)*d+3]))
            for D in Ds:
                g,v=check(c,D,direct=D<=12);cnt['rings']+=1;cnt['generators']+=g;cnt['power_valuations']+=v;cnt['direct_rings']+=D<=12
        for c,D in [(3,D) for D in range(2,13)]+[(4,D) for D in range(3,11)]:
            g,v=check(c,D,True);cnt['rings']+=1;cnt['generators']+=g;cnt['power_valuations']+=v;cnt['direct_rings']+=1
        print(dict(cnt))
    else:print(formula(args.c,args.D))
