#!/usr/bin/env python3
"""Exact rational certificate for odd midpoint edge signs, d=11,...,63.
No floating point. See associated manuscript for deductions.
"""
from fractions import Fraction as Q
from math import comb, factorial

def T(d):
    if d==11:return 192
    if d==12:return 100
    if d==13:return 90
    if d==14:return 80
    if d==15:return 78
    if d==16:return 50
    if d==17:return 38
    if d==18:return 30
    if d<=21:return 28
    if d<=27:return 26
    return 24

def B(N,n):return comb(N+n-1,n)
def P(N,d,n):
    b=B(N,n); x=Q(1)
    for j in range(1,d):x*=1+Q(j,b)
    return x

def U(N,d,n):
    return Q(n*(N+n),(n+1)*(N+n-1))**d*P(N,d,n-1)
def amp_lo(N,d,n,c):
    return c**n*Q(B(N,n)*(n+1)**n,(N+n)**n)**d/factorial(d)
def amp_hi(N,d,n,c):
    return c**n*Q((n+1)**n,factorial(n))**d*P(N,d,n)**(n+1)/factorial(d)
def center5_sq(N,d):
    return (Q(B(N,5)**2)*Q(B(N,4),B(N,6))**5)**d/factorial(d)**2

def tests(N,d):
    # C(5)>7/5 means J>=6; all inherited row hypotheses satisfied.
    if N<T(d)+1:return False
    if sum(Q(d,(5+k)**2) for k in range(1,N))<=Q(7,5):return False
    for n in range(3,7):
        c=max(Q(7,5),sum(Q(d,(n+k)**2) for k in range(1,N)))
        if c-Q(d*(d-1),2*B(N,n-1))<=Q(139,100):return False
    if Q(7,5)-Q(d*(d-1),2*B(N,6))<=Q(139,100):return False
    if B(N,2)<=d*(N-1):return False
    # R_{J-2}/2 < 1/2, enough for seam since C(J)>1.
    if Q(d*(d-1),2*B(N,4))>=1:return False
    u2,u3,u4,u5=(U(N,d,n) for n in range(2,6))
    if u2>=Q(1,4) or center5_sq(N,d)<=1000000:return False
    if d<=23:
        c=Q(3,4); left=u3/c
        return left<1-c and (1-c-left)*amp_lo(N,d,3,c)>1
    a,b=Q(1,3),Q(3,4)
    l3=u3/a; l4=u4/b; r5=b*u5
    if max(l3,l4,r5)>=1:return False
    # Inner constant dominance; weighted nonconstant dominance for derivative.
    inner_abs=1+l3/(1-l3)+a/(1-a)
    inner_der=l3/(1-l3)+a/(1-a)+a/(3*(1-a)**2)
    if amp_hi(N,d,3,a)*inner_abs>=1 or inner_der>=1:return False
    # Outer n=4 dominance, using sharper ratio beyond n=5.
    outer_abs=l4/(1-l4)+b/(1-r5)
    outer_der=outer_abs+b/(4*(1-r5)**2)
    if outer_abs+1/amp_lo(N,d,4,b)>=1 or outer_der>=1:return False
    # Unique negative critical point in the cluster bracket c=.7,.8.
    lo,hi=Q(7,10),Q(4,5)
    ll=u3/lo; rr=hi*u4
    if max(ll,rr)>=1 or hi*u4>=b:return False
    omit=ll/(1-ll)+hi*rr/(1-rr)
    omit_der=ll/(1-ll)+hi*(Q(4,3)*rr/(1-rr)+rr/(3*(1-rr)**2))
    if omit_der>=Q(1,15):return False
    # Three-term minimum strictly positive even after omitted terms.
    if Q(1,4)*amp_hi(N,d,3,Q(3,4))+amp_hi(N,d,3,hi)*omit>=1:return False
    return True

def cutoff(d):
    lo=T(d)
    hi=lo+1
    while not tests(hi,d):hi*=2
    while hi-lo>1:
        mid=(hi+lo)//2
        if tests(mid,d):hi=mid
        else:lo=mid
    assert tests(hi,d)
    return hi

if __name__=='__main__':
    for d in range(11,64):
        n=cutoff(d)
        print(f'd={d} N0={n} odd_t_min={n-1 if n%2==0 else n} nonreal={2 if d<=23 else 4} PASS',flush=True)
