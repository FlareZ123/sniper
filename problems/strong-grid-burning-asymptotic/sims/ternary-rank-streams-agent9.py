#!/usr/bin/env python3
"""Exact rank and line-sum checker for the ternary strong-grid cover."""
import argparse
import itertools
from fractions import Fraction

def rank_streams(d):
    m=3**d
    # Little-endian ternary digits. H even #1; L_b odd #1 and #2 mod 2=b.
    bins=[[[] for _ in range(d+1)] for _ in range(3)]
    for i in range(m):
        q=i; ones=twos=0
        for _ in range(d):
            q,r=divmod(q,3); ones+=r==1;twos+=r==2
        cls=0 if ones%2==0 else 1+twos%2
        bins[cls][ones].append(i)
    streams=[list(itertools.chain.from_iterable(c)) for c in bins]
    h,l0,l1=map(len,streams)
    rank=[-1]*m
    for j,i in enumerate(streams[0]):rank[i]=j
    for j,i in enumerate(streams[1]):rank[i]=m-1-j
    for j,i in enumerate(streams[2]):rank[i]=h+l1-1-j
    assert sorted(rank)==list(range(m))
    return rank,h,l0,l1

def check(d):
    rank,h,l0,l1=rank_streams(d);m=len(rank)
    best=0;worst=None;count=0
    for i in range(d):
        s=3**i
        for base in range(0,m,3*s):
            for k in range(s):
                inds=(base+k,base+k+s,base+k+2*s)
                q=sum(rank[j] for j in inds)
                if q>best:best=q;worst=(i,inds,tuple(rank[j] for j in inds))
                count+=1
    assert count==d*m//3
    # Every line sum of gap capacities G-2rank is >=2G at G=2*best.
    # The rank cutoff provides the common cell boundary; verify all line allocations.
    g=2*best;u=[g-2*j for j in rank]
    if g and min(u)>=0:
        ustar=g-2*(h-1)
        for i in range(d):
            s=3**i
            for base in range(0,m,3*s):
                for k in range(s):
                    a,b,c=base+k,base+k+s,base+k+2*s
                    assert u[a]+u[b]+u[c]>=2*g
                    assert (rank[a]<h)==(rank[c]<h)!=(rank[b]<h)
                    assert (g-u[a])+(g-u[c])<=u[b]
                    if rank[b]<h:
                        assert g-u[a]>=g-ustar and g-u[c]>=g-ustar
    return best,m,h,l0,l1,worst,count

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-d',type=int,default=10);a=p.parse_args()
    total=0
    for d in range(1,a.max_d+1):
        best,m,h,l0,l1,worst,count=check(d);total+=count
        print(f'd={d} M={m} H={h} L0={l0} L1={l1} max_rank_sum={best} x_d={float(Fraction(best,m)):.9f} worst={worst} lines={count}',flush=True)
    print(f'PASS {total} lines')
