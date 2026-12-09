#!/usr/bin/env python3
"""Exact coefficient tests for the two scalar cycle factorizations and cutoff barrier."""
from fractions import Fraction as Q
from math import factorial
from collections import defaultdict

def exp_cycle(c):
    E=[Q(1)]
    for n in range(1,len(c)):
        E.append(sum(c[k]*E[n-k] for k in range(1,n+1))/n)
    return E

def exc(a,N):
    A={0:Q(1)}; out=[Q(1)]
    for r in range(1,N+1):
        B=defaultdict(Q)
        for h,x in A.items():
            for k in range(max(a-h,0), a*(N-r+1)-h+1):
                B[h+k-a]+=x/Q(factorial(k))
        A=B;out.append(A[0])
    return out

def binom_real(x,k):
    z=Q(1)
    for i in range(k): z*= (x-i)/(i+1)
    return z

def meander(a,b,N):
    A={0:Q(1)};out=[Q(1)]
    for n in range(1,N+1):
        B=defaultdict(Q)
        for h,x in A.items():
            for l in range(h+b+1):
                B[h+b-l]+=x*binom_real(a+l-1,l)
        A=B;out.append(sum(A.values()))
    return out

def cutoff():
    import sympy as s
    x=s.symbols('x'); L=3
    def integ(p,a,b):return s.integrate(p,(x,a,b))
    def step(f):
        sums=[integ(p,i,i+1) for i,p in enumerate(f)]
        return [sum(sums)]+[s.expand(sum(sums[i:])+integ(f[i-1],x-1,i)) for i in range(1,L)]
    def wedge(f,g):
        A=B=s.S(0);v=s.S(0)
        for i in range(L):
            F=A+integ(f[i],i,x);G=B+integ(g[i],i,x)
            v+=integ(F*g[i]-G*f[i],i,i+1)
            A+=integ(f[i],i,i+1);B+=integ(g[i],i,i+1)
        return v
    f=step([s.S(1),s.S(0),s.S(0)]); g=[s.S(1),s.S(1),s.S(0)]
    vals=[]
    for r in range(2,6):
        vals.append(wedge(f,g));f=step(f);g=step(g)
    assert vals==[s.Rational(2,3),s.Rational(61,60),s.Rational(211,120),s.Rational(6539,2160)]
    assert vals[1]*vals[3]-vals[2]**2 == -s.Rational(181,12960)
    print('cutoff exact:', vals, 'negative minor -181/12960')

def main():
    N=12
    for a in range(1,5):
        c=[Q(1)]+[Q(r**(a*r),factorial(a*r)) for r in range(1,N+1)]
        assert exc(a,N)==exp_cycle(c),a
    for a in map(Q,['1/2','1','3/2','2','7/3']):
        for b in range(1,5):
            c=[binom_real((a+b)*n,b*n) for n in range(N+1)]
            assert meander(a,b,N)==exp_cycle(c),(a,b)
    print('24 exact scalar cycle factorizations through index 12')
    cutoff()
if __name__=='__main__':main()
