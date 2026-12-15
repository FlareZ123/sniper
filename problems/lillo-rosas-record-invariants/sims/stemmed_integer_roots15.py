#!/usr/bin/env python3
"""Exact all-leaf-count negative integer root test for stemmed-star residuals."""
from math import comb
import argparse
import time

def value(s, r, j):
    # U_(s,r)(-j)=sum_(k=0)^r binom(s+k-1,k)(-j)^(r-k).
    v = 1
    c = 1
    for k in range(1, r+1):
        c = c * (s+k-1) // k
        v = -j*v+c
    return v

def crossing(s, j):
    # For r=2k+1, U(-j) is positive before the real root crosses j,
    # negative afterward. (H(-1/j) has the opposite sign.)
    lo=0
    hi=1
    while value(s, 2*hi+1, j)>0:
        lo=hi
        hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if value(s, 2*mid+1, j)>0:
            lo=mid
        else:
            hi=mid
    r=2*hi+1
    return r, value(s,r,j)==0

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-stem',type=int,default=200)
    ap.add_argument('--min-stem',type=int,default=2)
    args=ap.parse_args()
    start=time.monotonic(); tests=0; roots=[]; max_cross=(0,0,0)
    for s in range(args.min_stem,args.max_stem+1):
        for j in range(2,s):
            r,zero=crossing(s,j)
            tests+=1
            max_cross=max(max_cross,(r,s,j))
            if zero:
                roots.append((s,r,j)); print('ROOT',s,r,j,flush=True)
        if s%100==0 or s==args.max_stem:
            print('THROUGH',s,'crossings',tests,'roots',len(roots),'max_cross',max_cross,'seconds',round(time.monotonic()-start,2),flush=True)
    print('RESULT',args.min_stem,args.max_stem,tests,roots,max_cross,flush=True)
    if roots: raise SystemExit(1)

if __name__=='__main__': main()
