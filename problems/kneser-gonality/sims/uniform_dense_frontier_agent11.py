#!/usr/bin/env python3
"""Exact degree-majority boundary at generalized Kneser's Wilson threshold."""
from math import comb
import argparse


def majority(r, t):
    k = r+t
    n = (r+1)*(t+1)
    term = comb(n-k, k)
    adj = term
    for i in range(t-1):
        a, rem = divmod(term*(k-i)**2, (i+1)*(n-2*k+i+1))
        assert rem == 0
        term = a
        adj += term
    return 2*adj > comb(n, k)


def frontier(t):
    if t == 3:
        assert majority(3,3) and majority(4,3) and not majority(5,3)
        return 4
    lo = t*t-2*t-2
    hi = t*t-t+1
    assert lo >= t+2 and majority(lo,t) and not majority(hi,t)
    while hi-lo>1:
        mid=(lo+hi)//2
        if majority(mid,t): lo=mid
        else: hi=mid
    assert majority(lo,t) and not majority(lo+1,t)
    return lo


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-t',type=int,default=32)
    args=p.parse_args()
    for t in range(3,args.max_t+1):
        print(t,frontier(t),flush=True)
