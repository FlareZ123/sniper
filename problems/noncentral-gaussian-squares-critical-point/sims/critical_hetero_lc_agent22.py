#!/usr/bin/env python3
"""Exact finite coefficient cases and rational checks for endpoint Lorentzian lemma."""
from fractions import Fraction as F
from itertools import product,combinations
from math import comb,factorial
import random


def conv(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return z


def parts(total,r,minimum=2):
    if r==1:
        if total>=minimum:yield (total,)
        return
    for a in range(minimum,total-(r-1)*minimum+1):
        for p in parts(total-a,r-1,minimum):yield (a,)+p


def g(N):
    # Exponent a-1; multiply by N! (N-2)! to clear denominators.
    return [comb(N,a)*comb(N-2,a-1) for a in range(1,N)]


def central(Ns):
    p=[1]
    for N in Ns:p=conv(p,g(N))
    k=sum(Ns)//2;t=len(Ns);m=k-t
    return (p[m],p[m-1] if m else 0)


def varA(N):
    V=F(N*(N-2),4*(2*N-3))
    A=F(N*(N-3)*(N-2)*(N-1),4*(2*N-5)*(2*N-3)**2)
    return V,A


def check_finite():
    counts={}
    # For r=2 analytic k>=17, for r=3 analytic k>=9.
    for r,stop in [(2,17),(3,9)]:
        ct=0
        for k in range(r,stop):
            for Ns in parts(2*k,r):
                c0,c1=central(Ns)
                assert (k+1)*c1<=(k-1)*c0,(r,k,Ns,c0,c1)
                ct+=1
        counts[r]=ct
    return counts


def check_moments():
    ct=0
    for N in range(2,101):
        p=g(N);den=sum(p);mu=F(N,2)
        v=sum(F(w,den)*(F(a+1)-mu)**2 for a,w in enumerate(p))
        c4=sum(F(w,den)*(F(a+1)-mu)**4 for a,w in enumerate(p))-3*v*v
        V,A=varA(N)
        assert V==v and A==(v+2*c4)/3
        assert V<=F(N,8)-F(1,16)
        assert A>=max(F(0),F(N-3,32));ct+=1
    return ct


def check_large_bound():
    ct=0
    for r in range(2,12):
        for k in range(r,300):
            if (r==2 and k<17) or (r==3 and k<9):continue
            v=F(k,4)-F(r,16)
            a=max(F(0),F(2*k-3*r,32))
            assert 4*v-3*a/(v+1)<=k-1,(r,k,v,a)
            ct+=1
    return ct


def check_random():
    rng=random.Random(2222);ct=0
    for _ in range(500):
        r=rng.randrange(2,10);Ns=[rng.randrange(2,40) for _ in range(r)]
        if sum(Ns)%2:Ns[-1]+=1
        k=sum(Ns)//2;c0,c1=central(Ns)
        assert (k+1)*c1<=(k-1)*c0
        ct+=1
    return ct

if __name__=='__main__':
    print('finite exceptional cases:',check_finite())
    print('exact hypergeometric moments:',check_moments())
    print('rational analytic-bound instances:',check_large_bound())
    print('extra exact coefficient checks:',check_random())
    print('PASS')
