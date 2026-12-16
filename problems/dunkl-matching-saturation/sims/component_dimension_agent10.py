#!/usr/bin/env python3
"""Component-size codimension formula and exact modular rank checks.
Requires NumPy only for odd-prime rank tests.
Run from this directory; see ../im-results/component-dimension-agent10.md.
"""
import argparse
import functools
from prism_dimension_agent10 import (
    nc, ballot_masks, support, signed_support, gf2_rank, matrix_rank_mod, catalan,
    parts3 as _parts3
)
@functools.lru_cache(None)
def parts3(n):
    return tuple(_parts3(n)) if n >= 0 else ()
def partitions_int(n,lo=1):
    if n==0:
        yield ()
    for i in range(lo,n+1):
        for p in partitions_int(n-i,i):
            yield (i,)+p
def odds(lo,hi):
    return (hi+1)//2-lo//2
def detmult(lam):
    a,b,c=lam
    return odds(b,a)*odds(c,b)*odds(0,c)
@functools.lru_cache(None)
def kostka3(lam,m):
    if not m:
        return int(sum(lam)==0)
    if sum(lam)!=sum(m):
        return 0
    a,b,c=lam
    return sum(kostka3(mu,m[:-1]) for mu in parts3(sum(lam)-m[-1])
               if a>=mu[0]>=b>=mu[1]>=c>=mu[2])
@functools.lru_cache(None)
def det_series_coeff(m):
    if any(x<0 for x in m):
        return 0
    return sum(detmult(lam)*kostka3(lam,m) for lam in parts3(sum(m)))
def blockdef(m):
    js=[i for i,x in enumerate(m) if x>=2]
    s=0
    for bit in range(1<<len(js)):
        mm=list(m)
        for h,j in enumerate(js):
            if bit>>h&1:
                mm[j]-=2
        s+=(-1)**bit.bit_count()*det_series_coeff(tuple(mm))
    return s
def three_def(m):
    a,b,c=m
    return sum(max(0,min(b-1-i,c-1-j)+1)
               for i in range(min(a,b)) for j in range(min(a-i,c)))
def partition_paths(sizes):
    extra=[]
    s=0
    for z in sizes:
        extra.extend((i,i+1) for i in range(s,s+z-1))
        s+=z
    return extra
def cross_matchings(k,arcs):
    nbr={i:[j for j in range(k) if (i,j) in arcs] for i in range(k)}
    def rec(i,used,matchedA,edges):
        if i==k:
            if (k-len(edges))%2==0:
                yield (tuple(edges),tuple(j for j in range(k) if j not in matchedA),
                       tuple(k+j for j in range(k) if j not in used))
            return
        yield from rec(i+1,used,matchedA,edges)
        for j in nbr[i]:
            if j not in used:
                yield from rec(i+1,used|{j},matchedA|{i},edges+[(i,k+j)])
    yield from rec(0,set(),set(),[])
def cobipartite_nc(k,arcs):
    for cross,a,b in cross_matchings(k,arcs):
        aa=list(nc(a)); bb=list(nc(b))
        for ma in aa:
            for mb in bb:
                yield cross+ma+mb
def rank_aug2(k,extra):
    arcs=set(extra)|{(i,i) for i in range(k)}
    idx={s:i for i,s in enumerate(ballot_masks(k))}
    return gf2_rank(sum(1<<idx[s] for s in support(m) if s in idx)
                    for m in cobipartite_nc(k,arcs))
def rank_augp(k,extra,p):
    import numpy as np
    arcs=set(extra)|{(i,i) for i in range(k)}
    idx={s:i for i,s in enumerate(ballot_masks(k))}
    def rows():
        for m in cobipartite_nc(k,arcs):
            x=np.zeros(len(idx),dtype=np.int64)
            for mask,val in signed_support(m).items():
                if mask in idx:
                    x[idx[mask]]=val
            yield x
    return matrix_rank_mod(rows(),p)
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-binary",type=int,default=8)
    parser.add_argument("--max-odd",type=int,default=6)
    parser.add_argument("--max-three",type=int,default=30)
    args=parser.parse_args()
    n2=nodd=n3=0
    for k in range(1,max(args.max_binary,args.max_odd,args.max_three)+1):
        for m in partitions_int(k):
            # For larger k, only compare the two formulae for three components.
            if k>max(args.max_binary,args.max_odd) and len(m)!=3:
                continue
            d=blockdef(m)
            assert d>=0
            if len(m)==3 and k<=args.max_three:
                assert d==three_def(m),(m,d,three_def(m))
                n3+=1
            if k<=args.max_binary:
                assert rank_aug2(k,partition_paths(m))==catalan(k)-d,(m,d,2)
                n2+=1
            if k<=args.max_odd:
                for p in (3,5,101):
                    assert rank_augp(k,partition_paths(m),p)==catalan(k)-d,(m,d,p)
                    nodd+=1
        print("k",k,"PASS",flush=True)
    print("PASS binary",n2,"odd-prime",nodd,"three-component",n3)
if __name__=="__main__":
    main()
