#!/usr/bin/env python3
"""Exact scalar replay and moving-window count certificates for T>=10 log d."""
from fractions import Fraction as F
from math import comb, factorial
from odd_polylog130 import exp_bounds, log_bounds, index_data, normalized_peak_bounds
import argparse


def scalar_checks():
    assert exp_bounds(F(258,100))[1] < F(40,3)
    assert exp_bounds(F(52,10))[0] > 180
    assert exp_bounds(7)[0] > 1000
    assert F(47,4)*F(258,100)-F(52,10)-18-7>0
    assert F(3,4)*F(258,100)-F(1,18)-1>0
    assert (F(37**2,360)+F(37**3,6*180**2))/18<F(227,1000)
    assert (1-F(227,1000))*18-1-2>10
    assert F(37,180)<F(206,1000)
    assert F(39,4000*180)<F(1,1000)
    assert F(39,180)*(1+F(1,1000))<F(1,2)
    assert exp_bounds(F(1,720000))[1]*F(38,180)<F(212,1000)
    assert F(18,32)*(F(18,19)-F(206,1000))>F(417,1000)
    assert F(17**2,36)*(F(18,19)-F(206,1000))>F(59,10)
    assert exp_bounds(F(417,1000))[0]>F(100,66)
    assert exp_bounds(F(59,10))[0]>F(1000,3)
    assert exp_bounds(F(215,100))[1]<F(87,10)
    assert F(3,1000)+F(87,10)*F(212,1000)/2<F(95,100)
    assert F(66,100)+F(87,10)*F(212,1000)**2/2<F(95,100)
    assert F(9,10)/(2*(1+F(206,1000))**2)>F(30,100)
    assert F(30,100)-F(5,1000)-F(2,1000)-F(1,1000)>F(1,4)
    assert (F(1,1000)+F(1,10**6*180**2))/(1-F(1,37))<F(2,1000)
    assert F(180,37)>F(48,10) and exp_bounds(F(156,100))[1]<F(48,10)
    assert F(227,1000)*18+F(1,1000)+F(2,10**8)<F(17,100)*F(137,100)*18
    assert F(138,100)-F(3,10**8)>F(137,100)
    print('logarithmic cutoff scalar checks PASS')


def base_amplitude_bounds(T,j):
    # F_j=log B_j + j/2 log(B_{j-1}/B_{j+1}).
    if T is None:
        l,h=log_bounds(F(1,factorial(j)))
        u,v=log_bounds(j*(j+1))
    else:
        l,h=log_bounds(comb(T+j-1,j))
        u,v=log_bounds(F(j*(j+1),(T+j-1)*(T+j)))
    return l+F(j,2)*u,h+F(j,2)*v


def moving_count(d,T):
    Llo,Lhi,a0,m=index_data(d)
    if T is not None:
        assert T%2==0 and T>=10*Lhi, 'outside certified region'
    l2,_=log_bounds(2)
    factlo=(1+F(1,2*d))*Llo-1+l2/(2*d)
    # The proof allows any a meeting the relaxed endpoint bounds.
    candidates=[]
    for a in range(a0,m):
        lo,hi=base_amplitude_bounds(T,a)
        if lo>=Lhi-F(215,100) and hi<=factlo-F(1,20):
            candidates.append(a)
    assert candidates, 'increase log precision to locate the left edge'
    a=max(candidates)
    low=high=2*(a//2)
    undecided=[]
    for n in range(a|1,m,2):
        lo,hi=normalized_peak_bounds(d,T,n,Llo,Lhi,m)
        if hi<0:
            low+=2; high+=2
        elif lo<=0:
            high+=2; undecided.append(n)
    assert high-low<=2
    return low,high,a,undecided


def count_checks():
    cases=[(10**8,186),(10**9,208),(10**12,278),(10**20,462),(10**40,922),(10**80,1844)]
    for d,T in cases:
        x,y=moving_count(d,T),moving_count(d,None)
        assert x[0]==x[1] and y[0]==y[1] and x[0]>=y[0]
        print(f'd={d} T={T} N={x[:2]} left={x[2]} limit={y[:2]}')
    x,y=moving_count(10**80,1844),moving_count(10**80,None)
    assert x[0]-y[1]==10
    for ta,na in [(1940,196),(2458,194),(3368,192),(5398,190),(13874,188)]:
        x,y=moving_count(10**80,ta),moving_count(10**80,ta+2)
        assert x[:2]==(na,na) and y[:2]==(na-2,na-2)
        print(f'exact adjacent transition PASS: d=10^80 T={ta}->{ta+2}, N={na}->{na-2}')


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--d',type=int)
    p.add_argument('--T',type=int)
    a=p.parse_args()
    if a.d is None:
        scalar_checks(); count_checks()
    else:
        print(moving_count(a.d,a.T))

if __name__=='__main__':
    main()
