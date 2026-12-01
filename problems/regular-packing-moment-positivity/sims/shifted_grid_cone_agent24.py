#!/usr/bin/env python3
"""Exact diagnostics for zero-vertical shifted-grid cone reduction.
The proof uses the cone local limit theorem; finite calculations check only the model.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import acos, comb, log, pi, prod

def count_words(a, j):
    """Independent order-ideal DP on row chain counts; no gap transfer."""
    m = len(a)
    cap = tuple(ai*j+1 for ai in a)
    if m == 3:
        layer = [[0]*(cap[2]+1) for _ in range(cap[1]+1)]
        for x in range(cap[0]+1):
            previous = layer
            layer = [[0]*(cap[2]+1) for _ in range(cap[1]+1)]
            for y in range(cap[1]+1):
                if y and x < a[0]*min(j,(y-1)//a[1]+1)+1:
                    continue
                for z in range(cap[2]+1):
                    if z and y < a[1]*min(j,(z-1)//a[2]+1)+1:
                        continue
                    layer[y][z] = (previous[y][z] if x else 0) + (layer[y-1][z] if y else 0) + (layer[y][z-1] if z else 0) + int(x==y==z==0)
        return layer[cap[1]][cap[2]]
    dp = {(0,)*m: 1}
    for _ in range(sum(cap)):
        nxt = defaultdict(int)
        for x,w in dp.items():
            for i in range(m):
                if x[i] == cap[i]:
                    continue
                if i and x[i] % a[i] == 0 and x[i]//a[i] < j:
                    if x[i-1] < a[i-1]*(x[i]//a[i]+1)+1:
                        continue
                y = list(x); y[i] += 1
                nxt[tuple(y)] += w
        dp = nxt
    return dp[cap]

def count_transfer(a,j):
    """Independent previous-gap insertion recurrence (zero vertical case)."""
    d = len(a)-1
    c = a[1:]
    dp = {c:1}
    for _ in range(j-1):
        nxt = defaultdict(int)
        for x,w in dp.items():
            for ell in product(*(range(v+1) for v in x)):
                ext = ell+(0,)
                y = tuple(c[i]+x[i]-ext[i]+ext[i+1] for i in range(d))
                nxt[y] += w*prod(comb(ell[i]+a[i]-1,a[i]-1) for i in range(d))
        dp = nxt
    return sum(dp.values())

def exponent(a):
    x,y,z = a
    q = Fraction(x*z,(x+y)*(y+z))
    return q, 1+pi/acos(float(q)**0.5)

def main():
    n = 0
    for a in product(range(1,4),repeat=3):
        for j in range(1,6):
            assert count_words(a,j)==count_transfer(a,j),(a,j)
            n += 1
    for a in [(1,1),(1,3),(3,2),(1,1,1,1),(1,2,1,2)]:
        for j in range(1,5):
            assert count_words(a,j)==count_transfer(a,j),(a,j)
            n += 1
    print('Independent row-word and gap-transfer exact comparisons:',n)
    for a in [(1,1,1),(1,2,1),(2,1,2),(1,2,6),(2,1,3)]:
        q,alpha=exponent(a)
        lamlog = sum(a)*log(sum(a))-sum(x*log(x) for x in a)
        j1,j2=24,48
        e1,e2=count_words(a,j1),count_words(a,j2)
        observed=((j2-j1)*lamlog-log(e2)+log(e1))/log(j2/j1)
        print(f'a={a}: q={q}, predicted alpha={alpha:.6f}, finite slope={observed:.6f}')

if __name__=='__main__':
    main()
