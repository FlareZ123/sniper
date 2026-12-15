#!/usr/bin/env python3
"""Exact all-k Gegenbauer coefficient certificates by carry-free packing.

Pure standard library. Each nonnegative polynomial is evaluated in a
large integer base; a proved coefficient bound prevents any digit carry.
"""
from collections import Counter
from math import comb, prod
import argparse
from time import monotonic


def denominator(j):
    return Counter(range(1,4*j,2))+Counter(range(1,2*j,2))


def factors(m,K):
    ds=[denominator(j) for j in range(m+1)]
    H=Counter()
    for j in range(m+1):
        H |= ds[j]+ds[m-j]
    assert max(H.values(),default=0)<=4 and max(H,default=-1)<=K-2
    for j in range(m+1):
        l=m-j
        common=[(r+3,0,2) for r,e in (H-ds[j]-ds[l]).items() for _ in range(e)]
        for neg in (False,True):
            v=common.copy()
            if neg:
                v += [(K,1,0)]*2+[(K+3,1,2)]*2
                shifts=(-1,1)
            else:
                v += [(K+1,1,0)]*2+[(K+2,1,2)]*2
                shifts=(0,0)
            for i,b in zip((j,l),shifts):
                v += [(K+b-r,1,0) for r in range(2*i)]
                v += [(K+b+r+3,1,2) for r in range(2*i)]
            assert all(c>=0 and x>=0 and t>=0 for c,x,t in v)
            yield int(neg),comb(m,j)*(1<<m),v


def check(m):
    K=4*m+1
    fs=list(factors(m,K))
    upper=[0,0]; max_x=max_t=0
    for s,c,v in fs:
        upper[s]+=c*prod(a+b+d for a,b,d in v)
        max_x=max(max_x,sum(b!=0 for a,b,d in v))
        max_t=max(max_t,sum(d!=0 for a,b,d in v))
    stride=max_x+1
    # All coefficients bounded by the value at (1,1), and byte-aligned.
    width=(max(upper).bit_length()+8)//8
    sh=8*width; th=sh*stride
    z=[0,0]
    for s,c,v in fs:
        for a,b,d in v:
            y=c*a
            if b:y+=(c*b)<<sh
            if d:y+=(c*d)<<th
            c=y
        z[s]+=c
    n=stride*(max_t+1)
    arr=[v.to_bytes(n*width,'little') for v in z]
    positive=0
    for i in range(n):
        p=int.from_bytes(arr[0][i*width:(i+1)*width],'little')
        q=int.from_bytes(arr[1][i*width:(i+1)*width],'little')
        assert p>=q,(m,i%stride,i//stride,p-q)
        positive+=p>q
    return K,positive,n,width


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--min-m',type=int,default=2)
    p.add_argument('--max-m',type=int,default=20)
    args=p.parse_args()
    total=0
    for m in range(args.min_m,args.max_m+1):
        start=monotonic();K,positive,n,width=check(m);total+=positive
        print(f'm={m} K={K} positive={positive} digits={n} bytes/digit={width} seconds={monotonic()-start:.2f}',flush=True)
    print(f'PASS {args.max_m-args.min_m+1} angular orders, {total} positive coefficients',flush=True)
if __name__=='__main__':main()
