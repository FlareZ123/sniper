#!/usr/bin/env python3
"""Exact finite certificate for Cazenave Conjecture 6(iv), rank part.
No external libraries. All comparisons use integer dyadic enclosures.
"""
from fractions import Fraction
from itertools import permutations, product
from math import isqrt

S = 1 << 40

def root_lo(k):
    return isqrt(k*S*S)

def inv_lo(k):
    return isqrt(S*S//k)

def ceildiv(a,b):
    return (a+b-1)//b

def target2_hi(r):
    # Upper bound, in units of S, for 2*(3 sqrt(r)/2 + 1 - 3 sqrt(2)/2).
    return 3*(root_lo(r)+1-root_lo(2))+2*S

def dual_certificate(n):
    D=n-1
    p=inv_lo(D)
    a=p-ceildiv(S,2*D)
    # t_i = p_exact (sqrt(i)-1) - (i-1)/(2D), nonnegative.
    t=[0]+[max(0,p*(root_lo(i)-S)//S-ceildiv((i-1)*S,2*D))
           for i in range(1,D+1)]
    # q_i - p_exact >= max(0, q_i_lo - p_hi).
    x=[0]+[max(0,inv_lo(i)-(p+1)) for i in range(1,D+1)]
    b=min(t[i]+t[j]+x[i]*x[j]//S
          for i in range(1,D+1) for j in range(i,D+1))
    return a,b

def rows(n,key):
    a=[0]*n
    k=0
    for j in range(n):
        for i in range(j):
            if key>>k&1:
                a[i]|=1<<j
                a[j]|=1<<i
            k+=1
    return a

def canon(n,key):
    a=rows(n,key)
    d=[x.bit_count() for x in a]
    # Invariant ordered cells: degree and sorted list of neighbor degrees.
    cells={}
    for i in range(n):
        sig=(d[i],tuple(sorted(d[j] for j in range(n) if a[i]>>j&1)))
        cells.setdefault(sig,[]).append(i)
    groups=[list(permutations(cells[s])) for s in sorted(cells)]
    best=1<<(n*(n-1)//2)
    for parts in product(*groups):
        p=sum(parts,())
        b=0
        k=0
        for j in range(n):
            for i in range(j):
                b|=((a[p[i]]>>p[j])&1)<<k
                k+=1
        best=min(best,b)
    return best

def connected(a):
    seen=1
    while True:
        t=seen
        for i in range(len(a)):
            if seen>>i&1:
                t|=a[i]
        if t==seen:
            return seen==(1<<len(a))-1
        seen=t

def rank(a):
    n=len(a)
    b=[[Fraction((a[i]>>j)&1) for j in range(n)] for i in range(n)]
    r=0
    for j in range(n):
        p=next((i for i in range(r,n) if b[i][j]),None)
        if p is None:continue
        b[p],b[r]=b[r],b[p]
        for i in range(r+1,n):
            if b[i][j]:
                q=b[i][j]/b[r][j]
                for k in range(j,n): b[i][k]-=q*b[r][k]
        r+=1
    return r

def small_graphs():
    known_all=[0,1,2,4,11,34,156,1044]
    known_connected=[0,1,1,2,6,21,112,853]
    keys={0}
    checks=0
    min_gap=None
    for n in range(2,8):
        shift=(n-1)*(n-2)//2
        keys={canon(n,k|(mask<<shift)) for k in keys for mask in range(1<<(n-1))}
        assert len(keys)==known_all[n]
        conn=0
        for key in keys:
            a=rows(n,key)
            if not connected(a):continue
            conn+=1
            r=rank(a)
            if n==2:
                assert r==2 and a==[2,1]  # K2, exact equality.
                continue
            d=[x.bit_count() for x in a]
            R_lo=sum(inv_lo(d[i]*d[j]) for j in range(n) for i in range(j) if a[i]>>j&1)
            gap=2*R_lo-target2_hi(r)
            assert gap>0,(n,key,r,gap)
            min_gap=gap if min_gap is None else min(min_gap,gap)
            checks+=1
        assert conn==known_connected[n]
        print('order',n,'all',len(keys),'connected',conn,flush=True)
    return checks,min_gap

def main():
    checks=0
    min_gap=None
    for n in range(8,17):
        a,b=dual_certificate(n)
        for r in range(2,n+1):
            lower2=max(2*root_lo(n-1),2*n*a+r*b)
            gap=lower2-target2_hi(r)
            assert gap>0,(n,r,gap)
            min_gap=gap if min_gap is None else min(min_gap,gap)
            checks+=1
    print('dual checks',checks,'minimum certified 2*slack numerator',min_gap,'denominator',S,flush=True)
    checks,gap=small_graphs()
    print('small strict graphs',checks,'minimum certified 2*slack numerator',gap,'denominator',S,flush=True)
    print('PASS')

if __name__=='__main__':main()
