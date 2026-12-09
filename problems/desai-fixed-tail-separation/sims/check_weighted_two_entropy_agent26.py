#!/usr/bin/env python3
"""Exact scalar and finite certificate for weighted pure-vs-two reduction.
No floating point arithmetic is used. Assumes the prior author-level structural
and common-mass <=24 theorems; see weighted-two-grid-agent26.md.
"""
from fractions import Fraction as F
from math import comb, lcm, factorial
from functools import lru_cache

D0=10000
Q=1024
BITS=10
# L[s] <= Q*log2(s) < L[s]+1, by exact integer power.
L={s:(s**Q).bit_length()-1 for s in range(1<<BITS, (1<<(BITS+1))+1)}

@lru_cache(maxsize=131072)
def log_bounds(t):
    assert t>0
    k=t.bit_length()-1
    if k<=BITS:
        s=t<<(BITS-k)
        off=Q*(k-BITS)
        return L[s]+off,L[s]+off+1
    s=t>>(k-BITS)
    off=Q*(k-BITS)
    return L[s]+off,L[s+1]+off+1

def upper_mass(d,b,A,B):
    """floor exact coarse upper bound from gamma >= 1/2-1/d."""
    n=(b+1)*d
    # E(b,d)<1/2 all d; E(b,d)<1/10000 for d>=30.
    a0,b0=(1,2) if d<30 else (1,10000)
    H=2*b0-a0
    return (2*d*((n+1)*A*b0-H*B))//((d-2)*H*B)

def grid_excluded(d,b,e,C,B):
    # m=1+sum(l-1) is odd, m <= C for a nonempty common tail.
    m=C if C%2 else C-1
    k=m-1
    n=(b+1)*d
    assert k>0
    # binom(n+m,k) <= (exp(1)*(n+m)/k)^k < (11*(n+m)/(4*k))^k.
    # Use integer logarithm bounds to prove the strict power inequality.
    left=d*log_bounds(b)[0]+k*log_bounds(k)[0]
    right=(d*Q+log_bounds(b)[1]+log_bounds(b-2)[1]+log_bounds(m)[1]
           +e*log_bounds(b*d)[1]+k*log_bounds(11*(n+m))[1])
    if left>right:return 'log'
    # Exact coarser LCM bound, no reliance on logarithms in fallback.
    lhs=b**d
    rhs=b*(b-2)*m*(2**d)*B*comb(n+m,k)*(4**k)
    if lhs>rhs:return 'binomial'
    lm=1
    for j in range(2,m+1):lm=lcm(lm,j)
    rhs=b*(b-2)*m*(2**d)*B*comb(n+m,k)*lm
    if lhs>rhs:return 'lcm'
    return 'unresolved'

def scalar_checks():
    assert F(9,2)*F(2,3)**30 < F(1,10000)
    assert F(473,18)*F(455,18)/10000 < F(67,1000)
    assert F(473,18)/10000 < F(1,100)
    assert 1+1/(3-F(1,100))<F(27,20)
    assert F(67,1000)*F(27,20)/2 == F(1809,40000)
    assert F(40001,40000)*F(20000,19999)*F(5000,4999)*F(40000,38191)<F(21,20)
    assert 1+F(21,20)/49+F(1,40000)<F(41,40)<F(21,20)
    assert F(21,20)*F(4,81)*(4+F(26,5)/F(81,200))<F(7,8)
    assert F(21,20)*F(8,49)*(2+F(19,5)/F(5,4))<F(7,8)
    assert (3+F(5,2)*(30+F(1,9)+F(7,5))+F(25,4)*10*(10+F(1,9)))/10000<F(1,8)
    # atanh series: log(a/b)=2 sum t^(2i+1)/(2i+1), t=(a-b)/(a+b).
    def loglo(t,j):return 2*sum((t**(2*i+1)/ (2*i+1) for i in range(j)),F(0))
    def loghi(t,j):return loglo(t,j)+2*t**(2*j+1)/((2*j+1)*(1-t*t))
    assert loglo(F(1,5),2)>F(81,200)
    assert loglo(F(5,9),5)>F(5,4)
    assert loghi(F(1,3),4)<F(7,10)
    assert loghi(F(9,11),15)<F(231,100)
    assert F(7,10)+4*F(231,100)<10
    # exp(1)<11/4 by its series and geometric tail.
    assert sum((F(1,factorial(j)) for j in range(5)),F(0))+F(1,100)<F(11,4)
    # lcm(1,...,m) <= 4^(m-1), exact spot-check the inductive divisibility.
    lm=1
    for m in range(1,2001):
        lm=lcm(lm,m)
        assert lm<=4**(m-1)
    print('PASS exact scalar margins and log bounds',flush=True)

def run():
    scalar_checks()
    count={'bd':0,'small_mass':0,'log':0,'binomial':0,'lcm':0,'unresolved':0}
    survivors=[]
    for d in range(3,D0):
        for b in range(3,2*d,2):
            count['bd']+=1
            A=d*(d+1);B=b*d*(b*d-1);e=2
            C=upper_mass(d,b,A,B)
            if b>=7 and C<25:
                # upper_mass(d,b,2) strictly decreases in b; all further b and e are small mass.
                count['small_mass']+=1
                break
            if b<7:
                A*= (d+2)*(d+3);B*= (b*d-2)*(b*d-3);e=4
            while 2*e<=(b-1)*d+1:
                C=upper_mass(d,b,A,B)
                if C<25:
                    count['small_mass']+=1
                    break
                result=grid_excluded(d,b,e,C,B)
                count[result]+=1
                if result=='unresolved':survivors.append((d,b,e,C))
                A*= (d+e)*(d+e+1);B*= (b*d-e)*(b*d-e-1);e+=2
        if d%2000==0:print(d,count,flush=True)
    print('FINAL',count,'survivors',survivors[:30],flush=True)
    assert not survivors

if __name__=='__main__':run()
