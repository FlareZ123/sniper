#!/usr/bin/env python3
"""Exact test of the single residual odd-negative-Pell Y branch.
No claim of a bound on all indices.  Monotonicity on [n/2,n] is proved
in the accompanying note. Each rejection has a strict adjacent-integer
sign bracket, or an endpoint sign excluding the entire interval.
"""
import argparse

def check(x,n):
    g=3*n-x
    a=-4*g; b=4*g*n-8*n*n-2; c=g*(3*n*n+1)
    def f(t):return ((2*t+a)*t+b)*t+c
    def df(t):return (6*t+2*a)*t+b
    lo=(n+1)//2;hi=n
    fl=f(lo);fh=f(hi)
    if fl<0 or fh>0:return None
    if fl==0:return lo
    if fh==0:return hi
    t=772*n//1000
    if not lo<t<hi:t=(lo+hi)//2
    while hi-lo>1:
        ft=f(t)
        if ft==0:return t
        if ft>0:
            if f(t+1)<0:return None
            if f(t+1)==0:return t+1
            lo=t;fl=ft
        else:
            if f(t-1)>0:return None
            if f(t-1)==0:return t-1
            hi=t;fh=ft
        if hi-lo<=1:break
        slope=df(t)
        u=t-ft//slope if slope else (lo+hi)//2
        if not lo<u<hi:u=(lo+hi)//2
        t=u
    assert hi==lo+1 and f(lo)>0>f(hi)
    return None

def main():
    p=argparse.ArgumentParser();p.add_argument('--terms',type=int,default=256);args=p.parse_args()
    x=n=1
    for j in range(1,args.terms+1):
        x,n=721*x+1140*n,456*x+721*n
        assert 2*x*x-5*n*n==-3
        t=check(x,n)
        if t is not None:
            num=3*n*n+1
            print('integer root',j,n,x,t,'integral k?',num%(4*t)==0)
            if num%(4*t)==0:
                k=num//(4*t)
                if 0<t<k<n:raise SystemExit('PERFECT RESIDUAL COUNTEREXAMPLE')
    print('All',args.terms,'indices checked; last n bits',n.bit_length(),'; no admissible residual.')
if __name__=='__main__':main()
