#!/usr/bin/env python3
"""Exact enumeration using the proven z < 2*t*t cutoff."""
import argparse
import math

def solutions(t):
    if t<2:
        raise ValueError('t>=2 required')
    z=t;k=0;n=2*t
    R=L=math.factorial(2*t)
    yield n,k
    for z in range(t+1,2*t*t):
        # z increases by one, k fixed. R=prod(z-t+1..z+t),
        # L=prod(k+z+1..k+z+t)*prod(k+1..k+t).
        R=R*(z+t)//(z-t)
        n+=1
        L=L*n//(n-t)
        while L<R:
            # k increases by one, z fixed; n increases by one.
            k+=1;n+=1
            L=L*n*(k+t)//((n-t)*k)
        # R/L increases with z for fixed k, so K(z) is nondecreasing.
        if L==R:
            assert n==k+z+t and math.comb(n,k)==math.comb(n-t,k+t)
            yield n,k

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('max_t',type=int)
    ap.add_argument('--min-t',type=int,default=2)
    a=ap.parse_args()
    count=0
    points=0
    for t in range(a.min_t,a.max_t+1):
        sol=list(solutions(t))
        count+=len(sol)-1
        points+=2*t*t-t
        if len(sol)>1:
            print(t,sol,flush=True)
        if t%10==0 or t==a.max_t:
            print(f'checked through t={t}; z-values={points}; nontrivial={count}',flush=True)
if __name__=='__main__':
    main()
