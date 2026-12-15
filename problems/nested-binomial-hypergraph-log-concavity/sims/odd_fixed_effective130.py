#!/usr/bin/env python3
"""Exact scalar checks and tangent counts for 3 <= odd t <= 47, log d >=1200.

All interval arithmetic is rational. The analytic entropy and bulk proof is
separate; these checks do not claim end-to-end formalization of that proof.
"""
from fractions import Fraction as F
from math import factorial
from odd_polylog130 import exp_bounds
from odd_small_t130 import log_interval, hvalue, coeff_log, add, sub, mul
import argparse


def iroot(n,t):
    """floor(n**(1/t)), using integer arithmetic only."""
    if n<2: return n
    x=1<<((n.bit_length()+t-1)//t)
    while True:
        y=((t-1)*x+n//x**(t-1))//t
        if y>=x:
            assert x**t<=n<(x+1)**t
            return x
        x=y


def fixed_count(d,t):
    L=log_interval(d)
    assert L[0]>=1200 and 3<=t<=47 and t%2
    D=iroot(d,t)
    b=iroot(factorial(t)*(20*t-19)*d//20,t)
    lo=b+1; hi=10**8*(D+1)
    assert hvalue(d,t,lo)[1]<0<hvalue(d,t,hi)[0]
    j=None
    while hi-lo>1:
        k=(lo+hi)//2; x=hvalue(d,t,k)
        if x[0]>0: hi=k
        elif x[1]<0: lo=k
        else:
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
    # Do NOT construct j**j when j itself has hundreds of digits.
    P=2*j.bit_length()+192
    x=add(hvalue(d,t,j),sub(mul(log_interval(j,P),j),mul(log_interval(j+1,P),j+1)))
    err=F(1,d**90)
    if x[0]>2*err: return j-1,j-1,j,'odd breakpoint negative'
    if x[1]<-err: return j+1,j+1,j,'odd breakpoint positive'
    return j-1,j+1,j,'odd breakpoint unresolved'


def scalar_checks():
    e=lambda x: exp_bounds(F(x))
    assert e(F(1200,47))[0]>10**11
    assert e(F(4,3)-F(23,100))[0]>3
    assert F(13,100)*F(4,100)/(47**2*94)>F(2,10**8)
    assert F(1,100)/47**2>F(48,10**11)
    assert 5*e(1)[1]<14
    assert e(24)[0]>2*10**10
    assert F(1200,2)-F(1200,47)-12*47>10
    assert F(1200,2)-F(1200,3)-12*3>10
    assert e(10)[0]>2000
    assert e(19)[0]>10**8+1
    assert F(1,3000)<F(1,20)/47/(1+F(1,2))**2
    assert 3*10**8<e(20)[0]
    assert e(52)[0]>4*10**19
    assert e(80)[0]>2*10**8
    assert 47*46*48//24<4330
    assert 4330*64<e(13)[0]
    # 376^47 < e^280, factored to keep the exact Taylor bound small.
    assert e(F(280,47))[0]>376
    assert 92*64+F(2,9)*8**6<65000
    assert 92*16+F(2,9)*4**6<2500
    assert 92*16+F(5,18)*4**6<2700
    assert 2*92*4+F(5,3)*4**5<2500
    assert 2*92*8+F(4,3)*8**5<46000
    assert 64*16==1024
    assert 300-F(3,8)*1200<-100
    assert F(18,1)/F(9001,1000)>F(199,100)
    q=1/e(F(38,10))[0]
    assert F(101,100)*q/(1-q)<F(3,100)
    assert F(301,100)/4+F(1,100)<F(4,5)
    assert F(1,3000)/F(2,1000)**2>8
    assert F(998,1000)*F(89,10)>8
    assert F(2,1)/(e(4)[0]-1)<F(1,10)
    assert F(1,6)*F(2,3)>F(1,10)
    for t in range(3,48,2):
        for k in (0,1,2,9,10**20+123):
            assert iroot(k**t,t)==k
            assert iroot((k+1)**t-1,t)==k
    print('effective fixed-t entropy, Gamma-Laplace, pole and seam scalar checks PASS')


def main():
    p=argparse.ArgumentParser(); p.add_argument('--d',type=int); p.add_argument('--t',type=int)
    p.add_argument('--full',action='store_true',help='exact huge-d tangent cases (slow)')
    a=p.parse_args()
    if a.d is not None: print(fixed_count(a.d,a.t)); return
    scalar_checks()
    if a.full:
        for t in (47,3):
            x=fixed_count(10**522,t)
            assert x[0]==x[1]
            print(f'd=10^522 t={t}: {x}',flush=True)

if __name__=='__main__': main()
