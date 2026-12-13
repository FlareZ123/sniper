#!/usr/bin/env python3
"""Exact scalar and walk diagnostics for the BHM high-tail theorem."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb

def tail(d, r):
    if r > d:
        return F(0)
    if r <= 0:
        return F(1)
    return F(sum(comb(d, j) for j in range((d-r)//2+1)), 2**(d-1))

def path_hist(L):
    states={(0,0,0): 1}
    for _ in range(L):
        nxt=defaultdict(int)
        for (z,l,h),c in states.items():
            for w in (z-1,z+1):
                nxt[w,min(l,w),max(h,w)]+=c
        states=nxt
    hist=defaultdict(int)
    for (z,l,h),c in states.items():
        hist[h-l]+=c
    assert sum(hist.values())==2**L
    return hist

def exact_high_tail(L,r):
    return tail(L,r)+2*tail(L,r+1)+tail(L,r+2)

def diamond_tail(d,r):
    # The geodesic includes one of the two branches of the diamond.
    # Condition on i minus signs and count the two marked increments.
    out=F(0)
    for i in range((d-r)//2+1):
        v=F(2*i*(d-i),d*(d-1))
        out+=F(comb(d,i),2**(d-1))*F(2,3)*(1+v)
    return out

def envelope_even(x):return x+4*x/(1-x)**2+x/(1-x)
def envelope_odd(x):return 3*x+4*x/(1-x)**2+3*x/(1-x)

def main():
    paths=0; ratios=0; diamond=0; gap=0
    for L in range(1,81):
        hist=path_hist(L)
        for r in range(L//2+1,L+1):
            assert F(sum(c for k,c in hist.items() if k>=r),2**L)==exact_high_tail(L,r)
            paths+=1
    for d in range(2,301):
        for r in range(1,d+1):
            if (d-r)%2:continue
            m=(d-r)//2
            t=tail(d,r)
            assert tail(d-1,r)<=F(2*m,d)*t
            assert tail(d-2,r)<=F(4*m*(d-m),d*(d-1))*t
            if m and r*r>=2*d:
                assert tail(d-2,r)<=(1-F(r*r,2*d*d))*t
            ratios+=1
            if 32*m<=d:
                dt=diamond_tail(d,r)
                assert dt<=F(2,3)*(1+F(2*m,d-1))*t
                assert dt<=t
                diamond+=1
                if m:
                    rho=F(2*m,d)
                    x=2*rho
                    ub=dt+(3*x/(1-x)**2+F(5,2)*x/(1-x))*t
                    assert ub<exact_high_tail(d+1,r)
                    gap+=1
    assert envelope_even(F(2,15))==F(2528,2535)<1
    assert envelope_odd(F(1,8))==F(571,392)<F(3,2)
    assert F(5,6)-(F(64,93)+F(664,49)-F(30,31))/16==F(47,12152)>0
    print(f'PASS path-formula={paths} tail-ratios={ratios} diamond={diamond} diamond-gap={gap}')
if __name__=='__main__':main()
