#!/usr/bin/env python3
"""Independent exact regression for strict bounded-gap ULC (Agent 9).
Uses integer coefficient recurrences and direct subset enumeration for small n.
No external libraries. Finite tests are not the all-order proof.
"""
from math import comb
from itertools import combinations

def conv_interval(a, lo, hi, n):
    p = [0]
    for x in a:
        p.append(p[-1] + x)
    return [p[max(0, j-lo+1)]-p[max(0, j-hi)] for j in range(n+1)]

def check(d, n, saturation):
    assert d[n] == 1
    assert all(0 <= d[k] <= comb(n,k) for k in range(n+1))
    for k in range(1,n):
        a = d[k]**2 * comb(n,k-1)*comb(n,k+1)
        b = d[k-1]*d[k+1]*comb(n,k)**2
        assert a >= b, (n,k,d)
        assert (a == b) == (d[k] == 0 or (k >= 2 and saturation(k))), (n,k,d,a,b)

def brute(n, r, L=None, R=None):
    d = [0]*(n+1)
    for k in range(1,n+1):
        for s in combinations(range(n),k):
            if any(y-x>r for x,y in zip(s,s[1:])): continue
            if L is None:
                ok = n+s[0]-s[-1] <= r
            else:
                ok = s[0]<=L and n-1-s[-1]<=R
            d[k] += ok
    return d

def main():
    cycles=lines=brute_checks=0
    for n in range(1,37):
        for r in range(1,min(15,n+2)+1):
            f=[[1]+[0]*n]
            for k in range(n): f.append(conv_interval(f[-1],1,r,n))
            d=[0]+[n*f[k][n]//k for k in range(1,n+1)]
            assert all(n*f[k][n]%k==0 for k in range(1,n+1))
            check(d,n,lambda k:n-k+2<=r)
            cycles+=1
            if n<=10: assert d==brute(n,r);brute_checks+=1
            for L in range(r):
                left=[conv_interval(f[k],0,L,n) for k in range(n)]
                for R in range(r):
                    d=[0]+[sum(left[k-1][max(0,n-1-R):n]) for k in range(1,n+1)]
                    check(d,n,lambda k:n-k+1<=min(L,R))
                    lines+=1
                    if n<=8: assert d==brute(n,r,L,R);brute_checks+=1
    print(f'{cycles} cyclic, {lines} linear strictness checks; {brute_checks} direct subset comparisons: PASS')
if __name__=='__main__': main()
