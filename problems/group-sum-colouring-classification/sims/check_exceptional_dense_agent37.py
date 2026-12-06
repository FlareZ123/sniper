#!/usr/bin/env python3
"""Exact cyclotomic orbit coefficients and rationally certified radius comparisons.
Requires sympy. These finite diagnostics are not premises of the theorem.
"""
from collections import defaultdict
from itertools import product
from math import comb
from fractions import Fraction as Q
import sympy as sp

class Ring:
    def __init__(self,d):
        self.d=d
        x=sp.Symbol('x')
        p=sp.Poly(sp.cyclotomic_poly(d,x),x)
        self.degree=p.degree()
        self.mod=list(map(int,reversed(p.all_coeffs())))
        self.zero=(0,)*self.degree
        self.one=self.reduce([1])
        # 2cos(2pi/d) is the largest root of the real cyclotomic polynomial.
        real=sp.Poly(sp.minimal_polynomial(2*sp.cos(2*sp.pi/d),x),x)
        intervals=real.intervals(eps=sp.Rational(1,10**40))
        lo,hi=intervals[-1][0]
        self.lo,self.hi=Q(lo),Q(hi)
    def reduce(self,a):
        a=list(a)+[0]*max(0,self.d-len(a))
        for i in range(len(a)-1,self.degree-1,-1):
            c=a[i]
            if c:
                for j,k in enumerate(self.mod[:-1]):
                    if k:a[i-self.degree+j]-=c*k
        return tuple(a[:self.degree])
    def raw(self,a,b):
        c=[0]*self.d
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y:c[(i+j)%self.d]+=x*y
        return c
    def mul(self,a,b):return self.reduce(self.raw(a,b))
    def conj(self,a):return self.reduce([a[0]]+[0]*(self.d-len(a))+list(reversed(a[1:])))
    def orbit(self,a):
        a=list(a)+[0]*(self.d-len(a))
        opts=[]
        for k in range(self.d):
            v=self.reduce(a[k:]+a[:k]);opts.extend((v,tuple(-x for x in v)))
        return min(opts)
    def normraw(self,a):
        b=list(a)+[0]*(self.d-len(a)); c=self.raw(b,[b[0]]+list(reversed(b[1:])))
        assert all(c[k]==c[-k] for k in range(1,self.d))
        return c
    def interval_normdiff(self,a,b):
        c=[x-y for x,y in zip(self.normraw(a),self.normraw(b))]
        # Exact equality is decided in the full cyclotomic ring.
        if self.reduce(c)==self.zero:return 0
        # Evaluate c0 + sum c_k (2cos(2pi*k/d)) by interval recurrence.
        def add(a,b):return (a[0]+b[0],a[1]+b[1])
        def neg(a):return (-a[1],-a[0])
        def mul(a,b):
            v=[x*y for x in a for y in b];return min(v),max(v)
        z=(self.lo,self.hi);prev=(Q(2),Q(2));cur=z
        out=(Q(c[0]),Q(c[0]))
        for k in range(1,(self.d-1)//2+1):
            out=add(out,mul((Q(c[k]),Q(c[k])),cur))
            prev,cur=cur,add(mul(z,cur),neg(prev))
        assert out[0]>0 or out[1]<0,(self.d,a,b,out)
        return 1 if out[0]>0 else -1

def check(d,q):
    ring=Ring(d);a=(d-1)//2
    choices=[(s,t,comb(q,s)*comb(q-s,t)*(-1)**(q-s-t)) for s in range(q+1) for t in range(q-s+1)]
    # Global rotation does not alter a product. First compute exact coefficient by base.
    raw=defaultdict(int)
    for p in product(choices,repeat=d):
        ss=[x[0] for x in p];tt=[x[1] for x in p]
        if not any(ss) or not any(tt):continue
        base=ring.mul(ring.reduce(ss),ring.conj(ring.reduce(tt)))
        if base!=ring.zero:
            w=1
            for x in p:w*=x[2]
            raw[base]+=w
    spectrum=defaultdict(int)
    for base,c in raw.items():
        if c:spectrum[ring.orbit(base)]+=c
    spectrum={b:c for b,c in spectrum.items() if c}
    if q==1 and d==3:
        assert not spectrum
        print(d,q,'zero on 2d progression',flush=True);return 0
    if q==1:
        s=ring.reduce([0]+[1]*a);norm=ring.mul(s,ring.conj(s)); B=tuple(x-y for x,y in zip(norm,ring.one))
        expected={ring.orbit(B):2*d}
    else:
        A=ring.reduce([1]+[q]*a);B=ring.mul(A,ring.conj(A));phase=ring.mul(A,A)
        expected={ring.orbit(B):4*d*q,ring.orbit(phase):-d*q*(q-1),ring.orbit(ring.conj(phase)):-d*q*(q-1)}
        assert len(expected)==3
    for b,c in expected.items():assert spectrum.get(b)==c,(d,q,b,c,spectrum.get(b))
    for b,c in spectrum.items():
        cmp=ring.interval_normdiff(b,B)
        assert cmp==(0 if b in expected else -1),(d,q,b,c,cmp)
    print(d,q,'nonzero orbits',len(spectrum),'top',len(expected),'PASS',flush=True)
    return len(spectrum)

if __name__=='__main__':
    cases=[(3,q) for q in (1,3,5,7,9,11)]+[(5,1),(5,3),(7,1),(9,1),(11,1)]
    print('TOTAL',sum(check(d,q) for d,q in cases),'nonzero orbits',len(cases),'cases')
