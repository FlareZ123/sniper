#!/usr/bin/env python3
"""Literal tests of pure cyclotomic gates, including odd powers of pi.

Represent O/(pi^n) by pi-adic digits, with O=Z[zeta_p], pi=zeta_p-1.
The relation Phi_p(1+pi)=0 carries p*pi^i into higher powers of pi.
Enumerate generator images satisfying the original source presentations,
not the twisted quotient formula of the proof.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb

class D:
    def __init__(self,p,n):
        self.p=p;self.n=n
        self.zero=(0,)*n; self.one=(self.zero,0)
        self.elements=list(product(product(range(p),repeat=n),range(p)))
    def reduce(self,coeff):
        p,n=self.p,self.n
        x=list(coeff[:n])+[0]*max(0,n-len(coeff))
        for i in range(n):
            q,x[i]=divmod(x[i],p)
            if q:
                for j in range(1,min(p,n-i)):
                    x[i+j]-=q*comb(p,j+1)
        return tuple(x)
    @lru_cache(None)
    def add(self,a,b):return self.reduce([x+y for x,y in zip(a,b)])
    @lru_cache(None)
    def neg(self,a):return self.reduce([-x for x in a])
    @lru_cache(None)
    def act(self,t,a):
        if t==0:return a
        b=self.reduce([a[0]]+[a[i]+a[i-1] for i in range(1,self.n)])
        return self.act(t-1,b)
    def mul(self,x,y):
        a,t=x;b,u=y
        return self.add(a,self.act(t,b)),(t+u)%self.p
    def inv(self,x):
        a,t=x;t=(-t)%self.p
        return self.act(t,self.neg(a)),t
    @lru_cache(None)
    def power(self,x,k):
        y=self.one
        while k:
            if k&1:y=self.mul(y,x)
            x=self.mul(x,x);k//=2
        return y
    def proj(self,x):return x[1],x[0][0]
    def conj(self,x,y):return self.mul(self.mul(x,y),self.inv(x))
    def clear(self):
        self.add.cache_clear();self.neg.cache_clear();self.act.cache_clear();self.power.cache_clear()


def count(p,n,kind):
    Dn=D(p,n); e=2 if kind in ('C_p2','Mod','Mixed') else 1
    for a,t in Dn.elements:
        assert Dn.act(p,a)==a
        if t:assert Dn.power((a,t),p)==Dn.one
    X=[x for x in Dn.elements if Dn.power(x,p**e)==Dn.one]
    Y=[x for x in Dn.elements if Dn.power(x,p)==Dn.one]
    out=Counter()
    if kind.startswith('C_'):
        for x in X:out[((x[1],),(x[0][0],))]+=1
    else:
        for x in X:
            for y in Y:
                if kind in ('Elem','Mixed'):
                    ok=Dn.mul(x,y)==Dn.mul(y,x)
                elif kind=='Mod':
                    ok=Dn.conj(y,x)==Dn.power(x,1+p)
                elif kind=='Heis':
                    z=Dn.mul(Dn.conj(x,y),Dn.inv(y))
                    ok=Dn.power(z,p)==Dn.one and Dn.mul(z,x)==Dn.mul(x,z) and Dn.mul(z,y)==Dn.mul(y,z)
                else:raise ValueError(kind)
                if ok:out[((x[1],y[1]),(x[0][0],y[0][0]))]+=1
    Dn.clear()
    return out


def run():
    fibers=0
    for p,n,kind,h,a,e,tau in [(3,3,'C_p',1,1,1,0),(3,5,'C_p2',2,1,2,0),
              (5,5,'C_p',1,1,1,0),(3,3,'Elem',2,2,1,1),
              (3,4,'Elem',2,2,1,1),(3,3,'Heis',2,2,1,2),
              (3,5,'Mod',2,2,2,1),(3,5,'Mixed',3,2,2,1)]:
        c=count(p,n,kind);chars=list(product(range(p),repeat=a));zero=(0,)*a
        for f,b in product(chars,repeat=2):
            multiples={tuple(l*x%p for x in f) for l in range(p)}
            expected=p**((p-1)*h) if f==b==zero else p**(n-1+tau) if f!=zero and b in multiples else 0
            assert c[f,b]==expected,(p,n,kind,f,b,c[f,b],expected)
            fibers+=1
        print('PASS',p,n,kind,flush=True)
    # Literal equality of every projected character/short-parity fibre
    # for the modular order-27 source and its elementary abelian quotient.
    for n in range(1,5):
        assert count(3,n,'Mod')==count(3,n,'Elem'),n
    print(f'PASS: {fibers} literal cyclotomic gate fibres; four complete modular/abelian projected tables coincide.')

if __name__=='__main__':run()
