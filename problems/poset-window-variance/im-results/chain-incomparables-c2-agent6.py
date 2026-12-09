#!/usr/bin/env python3
"""Exact coefficient certificate for C2 with chain incomparables."""
from collections import defaultdict
import argparse
import numpy as np

def mul(p, terms):
    out=defaultdict(int)
    for u,c in p.items():
        for i,x in terms:
            if i<0: out[u]+=c*x
            else:
                v=list(u);v[i]+=1;out[tuple(v)]+=c*x
    return dict(out)

def verify(m,k,block=64,integer=False):
    d=m+1; z=(0,)*d; l=m-k
    def lin(c,t): return [(-1,c)]+[(j,1) for j in range(t)]
    def poly(mask):
        p={z:1}
        for j in range(m):
            p=mul(p,lin(j+1,d if mask>>j&1 else j+1))
        return p
    # multiplier, left mask, right mask, left extra, right extra
    terms=[]
    for r in range(m):
        for s in range(m-r):
            terms.append((1,(1<<r)-1,(1<<s)-1,True,True))
    for p in range(k+1):
        for q in range(l+1):
            if not p+q:continue
            r=((1<<(k-p))-1)|(((1<<q)-1)<<k)
            s=((1<<(l-q))-1)|(((1<<p)-1)<<l)
            if q:terms.append((-(p+q),r,s,False,True))
            if p:terms.append((-(p+q),r,s,True,False))
    cache={}
    for c,r,s,e,f in terms:
        for mask,extra,constant in [(r,e,k+1),(s,f,l+1)]:
            key=(mask,extra,constant)
            if key not in cache:
                p=poly(mask)
                cache[key]=mul(p,lin(constant,d)) if extra else p
    left=sorted(set().union(*(cache[r,e,k+1] for c,r,s,e,f in terms)))
    right=sorted(set().union(*(cache[s,f,l+1] for c,r,s,e,f in terms)))
    bound=sum(abs(c)*max(cache[r,e,k+1].values())*
              max(cache[s,f,l+1].values()) for c,r,s,e,f in terms)
    # Every product and every partial sum is exactly representable.
    assert bound < 2**(63 if integer else 53), bound
    dtype=np.int64 if integer else np.float64
    A=np.array([[c*cache[r,e,k+1].get(u,0)
                 for c,r,s,e,f in terms] for u in left],dtype=dtype)
    B=np.array([[cache[s,f,l+1].get(v,0) for v in right]
                 for c,r,s,e,f in terms],dtype=dtype)
    pos=zero=0
    for i in range(0,len(left),block):
        C=A[i:i+block]@B
        if C.min()<0:
            row,col=np.argwhere(C<0)[0]
            raise AssertionError((m,k,left[i+row],right[col],int(C[row,col])))
        pos+=int(np.count_nonzero(C>0));zero+=int(np.count_nonzero(C==0))
    print(f'm={m} k={k} dimensions={len(left)}x{len(right)} '
          f'terms={len(terms)} positive={pos} zero={zero} bound={bound}',flush=True)
    return pos

EXPECTED={1:[15],2:[269,324],3:[3986,4398],
          4:[56647,59577,59658],5:[799856,820965,821472],
          6:[11341003,11495852,11498612,11499038],
          7:[162004066,163156102,163170896,163173575],
          8:[2333225552,2341884042,2341963715,2341978428,2341980681]}
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('max_m',type=int,default=8,nargs='?')
    ap.add_argument('--min-m',type=int,default=1)
    ap.add_argument('--block',type=int,default=64)
    ap.add_argument('--integer',action='store_true')
    args=ap.parse_args()
    for m in range(args.min_m,args.max_m+1):
        for k in range(m//2+1):
            p=verify(m,k,args.block,args.integer)
            if m in EXPECTED:assert p==EXPECTED[m][k]
