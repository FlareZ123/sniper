#!/usr/bin/env python3
"""Literal generator-image checks for general cyclotomic chart fibers.
Only p=2 and p=3 even-length cyclotomic rings are used in these finite tests.
No equivariant-map or abelianization algorithm from the proof is used to count lifts.
"""
from itertools import product
from functools import lru_cache
from math import prod

class W:
    def __init__(self,p,e,n):
        assert p==2 or p==3 and n%2==0
        self.p=p; self.e=e; self.n=n; self.C=p**e
        self.mod=p**(n if p==2 else n//2)
        self.Z=(0,0,0,0); self.w=(1,0)
        for _ in range(n-e*(p-1)):
            self.w=self.msub(self.zeta(self.w),self.w)
        self.elts=list(product(range(self.C),range(self.mod),range(1 if p==2 else self.mod),range(p)))
        self.active={t:[x for x in self.elts if x[0]%p==0 and x[3]==t] for t in range(p)}
    def madd(self,x,y): return ((x[0]+y[0])%self.mod,(x[1]+y[1])%self.mod)
    def msub(self,x,y): return ((x[0]-y[0])%self.mod,(x[1]-y[1])%self.mod)
    def zeta(self,x):
        a,b=x
        return ((-a)%self.mod,0) if self.p==2 else ((-b)%self.mod,(a-b)%self.mod)
    @lru_cache(None)
    def sigma(self,t,c,a,b):
        for _ in range(t):
            a,b=self.madd(self.zeta((a,b)),(c*self.w[0]%self.mod,c*self.w[1]%self.mod))
        return c,a,b
    def mul(self,x,y):
        c,a,b,t=x; d,u,v,s=y
        _,u,v=self.sigma(t,d,u,v)
        return ((c+d)%self.C,(a+u)%self.mod,(b+v)%self.mod,(t+s)%self.p)
    @lru_cache(None)
    def pw(self,x,k):
        if k<0: return self.pw(self.inv(x),-k)
        z=self.Z
        while k:
            if k&1:z=self.mul(z,x)
            x=self.mul(x,x); k//=2
        return z
    @lru_cache(None)
    def inv(self,x):
        c,a,b,t=x
        d,u,v=self.sigma((-t)%self.p,(-c)%self.C,(-a)%self.mod,(-b)%self.mod)
        return (d,u,v,(-t)%self.p)
    def conj(self,x,y): return self.mul(self.mul(x,y),self.inv(x))
    def commutes(self,x,y): return self.mul(x,y)==self.mul(y,x)
    def roots(self):
        for x in self.elts:
            c,_,_,t=x
            if t and c%self.p: assert self.pw(x,self.C)!=self.Z
        for t in range(self.p):
            for c in range(self.p):
                ok=any(self.pw(x,self.C)==self.Z for x in self.elts if x[0]%self.p==c and x[3]==t)
                assert ok==(t==0 or c==0)

def pairs(w,f,rx,sy,relation):
    X=[x for x in w.active[f[0]] if w.pw(x,rx)==w.Z]
    Y=[y for y in w.active[f[1]] if w.pw(y,sy)==w.Z]
    return ((x,y) for x in X for y in Y if relation(x,y))

def source_count(w,kind,f):
    if kind=='C4':
        return sum(w.pw(x,4)==w.Z for x in w.active[f[0]])
    if kind in ('D8','Q8','D8xC4'):
        X=[x for x in w.active[f[0]] if w.pw(x,4)==w.Z]
        Y=w.active[f[1]]
        def ok(x,y):
            return w.pw(y,2)==(w.pw(x,2) if kind=='Q8' else w.Z) and w.conj(y,x)==w.inv(x)
        if kind!='D8xC4':return sum(ok(x,y) for x in X for y in Y)
        Z=[z for z in w.active[f[2]] if w.pw(z,4)==w.Z]
        return sum(w.commutes(x,z) and w.commutes(y,z) for x in X for y in Y if ok(x,y) for z in Z)
    if kind=='Heis3':
        def ok(x,y):
            z=w.mul(w.conj(x,y),w.inv(y))
            return w.pw(z,3)==w.Z and w.commutes(z,x) and w.commutes(z,y)
        return sum(1 for _ in pairs(w,f,3,3,ok))
    if kind=='Mod27':
        return sum(1 for _ in pairs(w,f,9,3,lambda x,y:w.conj(y,x)==w.pw(x,4)))
    if kind=='Cyclo729':
        # (Z/9)^2 semidirect C9, where conjugation by y acts as zeta on x.
        def ok(x,y):
            z=w.conj(y,x)
            return w.commutes(x,z) and w.conj(y,z)==w.inv(w.mul(x,z))
        return sum(1 for _ in pairs(w,f,9,9,ok))
    raise ValueError(kind)


def expected_k(kind,f):
    if kind=='C4':return 1
    if kind in ('D8','Q8','Mod27','Heis3'):return 2
    if kind=='D8xC4':return 3 if f[2] else 4
    if kind=='Cyclo729':return 5 if f[0]==0 else 3
    raise ValueError(kind)


def check():
    cases=[(2,2,n,kind,3 if kind=='D8xC4' else 1 if kind=='C4' else 2)
           for n in (2,3,4) for kind in ('C4','D8','Q8','D8xC4')]
    cases += [(3,1,n,'Heis3',2) for n in (2,4)]
    cases += [(3,2,4,'Mod27',2),(3,2,4,'Cyclo729',2)]
    num=0
    for p,e,n,kind,a in cases:
        w=W(p,e,n); w.roots()
        for f in product(range(p),repeat=a):
            if not any(f):continue
            v=source_count(w,kind,f)
            exp=p**(n+expected_k(kind,f))
            assert v==exp,(p,e,n,kind,f,v,exp)
            num+=1
        print('PASS',p,e,n,kind,flush=True)
        W.sigma.cache_clear();W.pw.cache_clear();W.inv.cache_clear()
    print('active fiber cases',num,'PASS')
    for d in range(1,8):
        B=7; ns=[4+2**i for i in range(d)]
        count=2**(B*d)+prod(2**B+2**(n+3) for n in ns)+3*2**(sum(ns)+3*d)+3*2**(sum(ns)+4*d)
        assert count==2**(B*d+2**d-1)*(5+3*2**d)
        B=8; ns=[3+2**i for i in range(d)]
        count=3**(B*d)+2*prod(3**B+3**(n+5) for n in ns)+6*3**(sum(ns)+3*d)
        assert count==3**(6*d+2**d)*(3**(2*d)+2)
    print('14 exact exponential identities PASS')

if __name__=='__main__':check()
