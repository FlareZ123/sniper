#!/usr/bin/env python3
"""Exact all-sum incidence DP and coefficient checks for exponent-four groups."""
from math import comb
import argparse

def expected(r, s, a, k, x, low):
    n = 1 << (2*r+s)
    if k == 2:
        return a != 2 and x == a
    return a == 2 and k == n//2-1 and (x in (0,2) or ((x & low)<<1) == 2)

def check(r,s,a):
    n = 1 << (2*r+s)
    K = n//2 - 1
    low = sum(1 << (2*i) for i in range(r))
    add = lambda x,y: (x^y)^(((x&y)&low)<<1)
    neg = lambda x: x^((x&low)<<1)
    U = [y for y in range(n) if y not in (0,a)]
    shifts = [[add(x,neg(y)) for x in range(n)] for y in U]
    p = [[0]*n for _ in range(K+1)]
    p[0][0] = 1
    for shift in shifts:
        for k in range(K,0,-1):
            row,prev = p[k],p[k-1]
            for x,z in enumerate(shift):
                row[x] += prev[z]
    good = [[v>0 for v in row] for row in p]
    for shift in shifts:
        inc = [0]*n
        for k in range(1,K+1):
            prev = p[k-1]
            inc = [prev[z]-inc[z] for z in shift]
            assert min(inc)>=0
            if k>=2:
                for x in range(n):
                    good[k][x] &= (n-2)*inc[x] == k*p[k][x]
    count=0
    for k in range(2,K+1):
        assert sum(p[k]) == comb(n-2,k)
        for x in range(n):
            assert good[k][x] == expected(r,s,a,k,x,low), (r,s,a,k,x,p[k][x])
            count += good[k][x]
    return (K-1)*n,count

def scalar_checks():
    count=0
    for M in (1<<d for d in range(2,12)):
        m=M-3
        C=lambda a,b: comb(a,b) if 0<=b<=a else 0
        d=lambda j: (-1)**(j//2)*C(m,j//2) if j>=0 else 0
        P=lambda j: d(j)+d(j-1)
        R=lambda j: P(j)+P(j-1)
        for j in range(M):
            assert (P(j)==0) == (j==M-2)
            assert R(j)!=0
            assert (d(j)+d(j-2)==0) == (j in (M-2,M-1))
            assert d(j)!=0
            if j:
                assert abs(R(j)) < C(2*M-3,j)
                assert abs(R(j)-R(j-1)) < C(2*M-2,j)
            count+=1
        assert P(M-3)>0 and d(M-3)>0
        assert d(M-1)==d(M-2)==-d(M-3)
        for k in range(3,2*M):
            for t in (0,1):
                l=(k-1-t)//2; l1=(k-2+t)//2
                for w in (0,1):
                    h0=P(l-1) if w==0 else P(l)
                    h1=d(l1)+d(l1-2) if w==t else 2*d(l1-1)
                    if h0==h1==0:
                        assert (k==2*M-2 and t==w==1) or (k==2*M-1 and t==w)
                    count+=1
    return count

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-log2-n',type=int,default=7)
    args=parser.parse_args()
    total=positives=0
    for r in range(2,args.max_log2_n//2+1):
        for s in range(args.max_log2_n-2*r+1):
            for a in [1,2]+([1<<(2*r)] if s else []):
                t,p=check(r,s,a)
                total+=t; positives+=p
            print(f'r={r}, s={s}, n={1<<(2*r+s)}: PASS',flush=True)
    print(f'PASS {total} reduced size/sum/direction parameters, {positives} positive designs; {scalar_checks()} scalar checks')
