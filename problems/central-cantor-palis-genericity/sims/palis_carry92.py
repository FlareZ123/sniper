#!/usr/bin/env python3
"""Exact periodic-digit prefix counting. No dependencies beyond Python 3.
The manuscript proves that accepted paths count distinct prefixes; a finite
closure and integer inequalities certify all listed nullity witnesses.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import lcm

class Ring:
    def __init__(self, coeff, lo, hi):
        self.coeff=tuple(coeff); self.n=len(coeff); self.lo=Q(lo); self.hi=Q(hi)
        self.zero=(0,)*self.n
        pol=self.coeff+(1,)
        assert 1<self.lo<self.hi
        assert self.eval_at(pol,self.lo)<0<self.eval_at(pol,self.hi)
        assert self.interval(tuple(i*pol[i] for i in range(1,len(pol))))[0]>0
    @staticmethod
    def eval_at(poly,x):
        z=Q(0)
        for a in reversed(poly):z=z*x+a
        return z
    def interval(self,poly):
        l=u=Q(0)
        for a in reversed(poly):
            v=(l*self.lo,l*self.hi,u*self.lo,u*self.hi)
            l=min(v)+a;u=max(v)+a
        return l,u
    def add(self,a,b):return tuple(x+y for x,y in zip(a,b))
    def sub(self,a,b):return tuple(x-y for x,y in zip(a,b))
    @lru_cache(None)
    def move(self,a,d=0):
        t=a[-1];return (d-t*self.coeff[0],)+tuple(a[i-1]-t*self.coeff[i] for i in range(1,self.n))
    def shift(self,a,k):
        for _ in range(k):a=self.move(a)
        return a
    @lru_cache(None)
    def sign(self,a):
        if a==self.zero:return 0
        l,u=self.interval(a)
        if l>0:return 1
        if u<0:return -1
        raise ArithmeticError(('ambiguous sign',a,l,u))

def automaton(R,m,maxstates=200000):
    P=len(m);zero=R.zero
    # (beta^P-1)|c| <= sum_{k=1}^P m[j+k] beta^(P-k).
    B=[]
    for j in range(P):
        a=zero
        for k in range(1,P+1):a=R.move(a,m[(j+k)%P])
        B.append(a)
    @lru_cache(None)
    def valid(j,c):
        y=R.sub(R.shift(c,P),c)
        return R.sign(R.sub(B[j],y))>=0 and R.sign(R.add(B[j],y))>=0
    states=[(0,frozenset())]; lookup={states[0]:0}; E=[]
    for j,S in states:
        row=[]
        for d in range(m[j]+1):
            T={R.move(zero,d-e) for e in range(d) if valid(j,R.move(zero,d-e))}
            for c in S:
                for e in range(m[j]+1):
                    y=R.move(c,d-e)
                    if valid(j,y):T.add(y)
            if zero in T:row.append(-1);continue
            v=((j+1)%P,frozenset(T))
            if v not in lookup:
                assert len(states)<maxstates,'state cap exceeded'
                lookup[v]=len(states);states.append(v)
            row.append(lookup[v])
        E.append(tuple(row))
    return states,E

def counts(E,N):
    # Backward DP: number of length-n paths from each state.
    v=[1]*len(E);yield v[0]
    for n in range(1,N+1):
        v=[sum(v[j] for j in row if j>=0) for row in E]
        yield v[0]

def maxrow(E,N):
    v=[1]*len(E)
    for n in range(N):v=[sum(v[j] for j in row if j>=0) for row in E]
    return max(v)

# name, ascending coefficients below leading monic term, root bracket,
# p,q, second-factor phase, states, successful exponent and count,
# rational growth upper bound and all-state path-length certificate.
CASES=[
 ('plastic-shift',(-1,2,-3),'2.324717957244746','2.324717957244747',1,2,1,52,184,25784239877755280899472206147781586654318644304363506877856218677208,'2.319',1696),
 ('quartic-frontier',(-1,-2,-2,-1),'2.31651242917313','2.31651242917314',1,2,0,375,242,19471499062240493831828215606204626478118450707894520485755760478141522103370930247271210,'2.312',1054),
 ('third-power',(-1,-2,-1),'2.14789903570478','2.14789903570480',1,3,0,69,129,6693833515138414200737661313509588599312832,'2.142',543),
 ('golden',(-1,-1),'1.61803398874989','1.61803398874990',2,3,0,30,36,32278353,'1.608',342),
 ('quartic', (1,0,-1,-2),'2.34859397699434','2.34859397699436',1,2,1,223,40,670983787229472,'2.328',742),
 ('cubic-nonunit',(-2,0,-2),'2.35930408597177','2.35930408597179',1,2,1,6923,32,840825206162,'2.34',192),
]
WEIGHTS=[19366,25057,19842,7272,1597,15257,1347,1174,1174,712,15294,2802,312,2712,884,758,15614,1539,3200,1748,712,3200,1539,347,347,758,6171,1241,2802,758,884,5814,758,2802,794,11222,347,1174,1347,1748,347,347,139,10399,794,2712,312,2445,312,15294,139,712]

def main():
    for name,co,lo,hi,p,q,h,size,n,N,alpha,L in CASES:
        R=Ring(co,lo,hi);P=lcm(p,q)
        m=tuple(int(j%p==0)+int(j%q==h) for j in range(P))
        S,E=automaton(R,m)
        assert len(S)==size and n%P==0
        actual=list(counts(E,n))[-1]
        assert actual==N and N<R.lo**n
        A=Q(alpha);assert A<R.lo and maxrow(E,L)<A**L
        # All examples are below thickness threshold but above dimension-one
        # product threshold; the uncompressed period cover is insufficient.
        t=lambda b:1/(b**p-1)+1/(b**q-1)
        assert t(R.lo)<1 and R.hi**(p*q)<2**(p+q)
        raw=1
        for a in m:raw*=a+1
        assert raw>R.hi**P
        if name=='plastic-shift':
            assert all(1000*sum(WEIGHTS[j] for j in row if j>=0)<=2319*WEIGHTS[i] for i,row in enumerate(E))
            seq=list(counts(E,64))[::2]
            assert seq[:7]==[1,6,36,206,1164,6502,36000]
            rec=(-30,66,36,6,-2,-25,10)
            assert sum(j==0 for j,_ in S)==26
            assert all(seq[i+7]==sum(rec[k]*seq[i+k] for k in range(7)) for i in range(26))
        if name=='quartic-frontier':
            assert Q('0.9886')<t(R.hi)<t(R.lo)<Q('0.9887')
            assert Q('0.4316')<1/R.hi<1/R.lo<Q('0.4318')
            assert Q('0.1863')<1/R.hi**2<1/R.lo**2<Q('0.1865')
        print(name,'period',m,'states',size,'prefix',n,N,'growth',alpha,'maxrow exponent',L,'thickness interval',float(t(R.hi)),float(t(R.lo)))
    print('PASS: all six exact contractions, growth bounds, arithmetic brackets and cubic recurrence')

if __name__=='__main__':main()
