#!/usr/bin/env python3
"""Exact interval certificate for the effective small-t tangent theorem.

Uses integer/dyadic arithmetic and Robbins' log-factorial bounds, not
complex root finding. The full count inherits the cited parity-free bulk.
"""
from fractions import Fraction as F
from math import comb, floor, ceil
from functools import lru_cache
from odd_polylog130 import exp_bounds
import argparse


def divup(p,q): return (p+q-1)//q


def log_unit(x,P):
    x=F(x); assert 1<=x<=2
    S=1<<P
    y=(x-1)/(x+1)
    l=y.numerator*S//y.denominator; h=divup(y.numerator*S,y.denominator)
    pl,ph=l,h
    l2=l*l//S; h2=divup(h*h,S)
    lo=hi=0; N=P//3+10
    for i in range(N):
        lo+=2*pl//(2*i+1); hi+=divup(2*ph,2*i+1)
        pl=pl*l2//S; ph=divup(ph*h2,S)
    hi+=divup(3*ph,2*N+1)
    return F(lo,S),F(hi,S)


@lru_cache(maxsize=32)
def log2(P): return log_unit(2,P)


def log_interval(x,P=192):
    x=F(x); assert x>0
    k=x.numerator.bit_length()-x.denominator.bit_length()
    u=x/F(2)**k
    if u<1: u*=2; k-=1
    l,h=log_unit(u,P); a,b=log2(P)
    return (l+k*a,h+k*b) if k>=0 else (l+k*b,h+k*a)


def atan_inv(q,N):
    s=sum((F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(N)),F(0))
    e=F((-1)**N,(2*N+1)*q**(2*N+1))
    return min(s,s+e),max(s,s+e)


@lru_cache(maxsize=16)
def log2pi(P):
    # Machin's identity pi=16 atan(1/5)-4 atan(1/239).
    l,h=atan_inv(5,P//4+12); a,b=atan_inv(239,P//14+12)
    pl,ph=16*l-4*b,16*h-4*a
    return log_interval(2*pl,P)[0],log_interval(2*ph,P)[1]


def logfact(n,P):
    if n<=1: return F(0),F(0)
    l,h=log_interval(n,P); a,b=log2pi(P)
    return (F(2*n+1,2)*l-n+a/2+F(1,12*n+1),
            F(2*n+1,2)*h-n+b/2+F(1,12*n))


def add(x,y): return x[0]+y[0],x[1]+y[1]
def sub(x,y): return x[0]-y[1],x[1]-y[0]
def mul(x,k): return (x[0]*k,x[1]*k) if k>=0 else (x[1]*k,x[0]*k)


@lru_cache(maxsize=1024)
def coeff_log(d,t,k):
    B=comb(t+k,t)
    P=2*(B+d).bit_length()+160
    # The absolute log errors after multiplication by B+d are tiny.
    return sub(sub(logfact(B+d-1,P),logfact(B-1,P)),logfact(d,P))


def amplitude(t,j):
    B=comb(t+j,t)
    return add(log_interval(B),mul(log_interval(F(j*(j+1),(t+j)*(t+j+1))),F(j,2)))


def hvalue(d,t,k):
    return sub(mul(coeff_log(d,t,k),k+1),mul(coeff_log(d,t,k+1),k))


def critical_log(d,t,j):
    q=log_interval(F(j**j,(j+1)**(j+1)),2*j.bit_length()+192)
    return add(hvalue(d,t,j),q)


def small_t_count(d,t):
    L=log_interval(d)
    assert L[0]>=200 and t>=49 and t%2 and t<=10*L[0]
    fact=mul(logfact(d,2*d.bit_length()+160),F(1,d))
    lo=floor(L[0]); hi=max(lo+1,t)
    while amplitude(t,hi)[0]<fact[1]:
        assert amplitude(t,hi)[1]<fact[0], 'base endpoint unresolved'
        hi*=2
    while hi-lo>1:
        k=(lo+hi)//2; x=amplitude(t,k)
        if x[0]>fact[1]: hi=k
        elif x[1]<fact[0]: lo=k
        else: raise ArithmeticError('base crossing unresolved; refine logs')
    u=hi; b=3*u//4
    lo=b+1; hi=2*u-1
    assert hvalue(d,t,lo)[1]<0 and hvalue(d,t,hi)[0]>0
    j=None
    while hi-lo>1:
        k=(lo+hi)//2; x=hvalue(d,t,k)
        if x[0]>0: hi=k
        elif x[1]<0: lo=k
        else:
            # At a possible exact adjacent tangent tie, strict concavity
            # and the neighboring signs localize the maximum to k,k+1.
            assert hvalue(d,t,k-1)[1]<0<hvalue(d,t,k+1)[0]
            assert max(abs(x[0]),abs(x[1]))<2*k*L[0]
            j=k; break
    n=hi if j is None else j
    if j is None:
        lam=mul(coeff_log(d,t,n),F(1,n))
        left=sub(sub(coeff_log(d,t,n),coeff_log(d,t,n-1)),lam)
        right=sub(lam,sub(coeff_log(d,t,n+1),coeff_log(d,t,n)))
        if left[0]>=2*L[1] and right[0]>=2*L[1]:
            return 2*(n//2),2*(n//2),n,'generic'
        if left[1]<=3*L[0]: j=n-1
        elif right[1]<=3*L[0]: j=n
        else: raise ArithmeticError('tangent gap unresolved')
    if j%2==0: return j,j,j,'even breakpoint'
    x=critical_log(d,t,j)
    # |V-(1-A)|<=A*d^-90; these log thresholds suffice.
    err=F(1,d**90)
    if x[0]>2*err: return j-1,j-1,j,'odd breakpoint negative'
    if x[1]<-err: return j+1,j+1,j,'odd breakpoint positive'
    return j-1,j+1,j,'odd breakpoint unresolved'


def scalar_checks():
    assert F(255,1000)*F(1005,1000)/F(3,4)<F(35,100)
    assert F(65,100)*200*48/249-1>11
    assert exp_bounds(11)[0]>49000
    assert F(65,100)*200*201>2000+401+F(40000,49)
    assert F(65,100)*2000/12-1>15
    assert exp_bounds(15)[0]>2001000
    assert F(65,100)/12>F(1,2001)
    assert F(18,625)*200/201>F(1,35)
    assert F(48,249)*(F(200,35)-F(101,100))>F(9,10)
    assert F(200*48,249)>38
    assert F(4)*249/(200*48)<F(11,100)
    assert (F(89,100)**2/2)*200**2*48/(201*249)>15
    assert exp_bounds(F(545,100))[0]>200
    assert F(200**2*48,2*401*449)>5
    assert (F(1,1000)+F(1,10**6*50**2))/(1-F(1,151))<F(2,1000)
    assert 60*200*exp_bounds(F(25,6))[1]+12<exp_bounds(20)[0]
    assert exp_bounds(20)[0]>10*200
    assert exp_bounds(10)[0]>2
    # Machin enclosure checked against the conventional decimal bounds.
    l,h=atan_inv(5,50); a,b=atan_inv(239,12)
    assert F('3.14159265358979323846264338327950288419716939937510')<16*l-4*b
    assert 16*h-4*a<F('3.14159265358979323846264338327950288419716939937511')
    print('small-t uniform scalar checks PASS')


def count_checks():
    for d,t in [(10**87,49),(10**87,99),(10**87,199),(10**87,999),(10**87,1999),(10**100,49),(10**120,49)]:
        x=small_t_count(d,t)
        assert x[0]==x[1]
        print(f'd=10^{len(str(d))-1} t={t}: N={x[:2]}, tangent={x[2]}, {x[3]}')


    d=1030591861304853871150683689100288375334898183512700947052439185874891649736984995384478
    j=2987; t=49
    assert critical_log(d,t,j)[0]>F(23,100)
    assert critical_log(d+1,t,j)[1]<F(-76,100)
    assert small_t_count(d,t)[:2]==(2986,2986)
    assert small_t_count(d+1,t)[:2]==(2988,2988)
    print('adjacent integer d transition PASS: 2986 -> 2988')
    # Independent exact check of the unconditional tangent-index theorem.
    for t in range(2,9):
        prev=1
        for d in range(1,101):
            best=1; v=comb(t+d,d) # p_1 = binom(t+d,d)
            for k in range(2,40):
                w=comb(comb(t+k,t)+d-1,d)
                if w**best>v**k: best,v=k,w
            assert best>=prev and best<39
            prev=best
    print('700 exact finite tangent-index regression cases PASS')


def main():
    p=argparse.ArgumentParser(); p.add_argument('--d',type=int); p.add_argument('--t',type=int)
    a=p.parse_args()
    if a.d is None: scalar_checks(); count_checks()
    else: print(small_t_count(a.d,a.t))

if __name__=='__main__': main()
