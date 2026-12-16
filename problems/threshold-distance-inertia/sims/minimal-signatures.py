#!/usr/bin/env python3
"""Exact unbounded minimal signatures via infinity-box enumeration.
None denotes an unbounded coordinate. No floating-point arithmetic.
"""
from fractions import Fraction
from functools import lru_cache
import argparse, json, time

def positive_index_diag(d):
    p=0; i=0; prev=None
    while i < len(d):
        x=Fraction(d[i]) if prev is None else Fraction(d[i])-2/prev
        if x>0: p+=1
        if x==0 and i+1<len(d):
            p+=1; i+=2; prev=None
        elif x==0:
            i+=1; prev=None
        else:
            prev=x; i+=1
    return p

@lru_cache(maxsize=200000)
def positive_index(u):
    p=0; d=[]
    for i, x in enumerate(u):
        if x is None:
            p+=1+positive_index_diag(d); d=[]
        else:
            d.append(x-(2 if i in (0,len(u)-1) else 0))
    return p+positive_index_diag(d)

def feasible(u): return positive_index(u) >= len(u)//2+1

def dominates(u,v):
    return all(a is None or (b is not None and a>=b) for a,b in zip(u,v))

def maximize(boxes):
    boxes=sorted(set(boxes), key=lambda u: (sum(a is None for a in u),sum(a or 0 for a in u)),reverse=True)
    keep=[]
    for u in boxes:
        if not any(dominates(v,u) for v in keep): keep.append(u)
    return keep

def witness(u):
    assert feasible(u)
    k=1
    while not feasible(tuple(x if x is not None else k for x in u)): k*=2
    v=[x if x is not None else k for x in u]
    for i,x in enumerate(v):
        lo,hi=1,x
        while lo<hi:
            mid=(lo+hi)//2; v[i]=mid
            if feasible(tuple(v)): hi=mid
            else: lo=mid+1
        v[i]=lo
    v=tuple(v)
    assert feasible(v)
    assert all(not feasible(v[:i]+(x-1,)+v[i+1:]) for i,x in enumerate(v) if x>1)
    return v

def enumerate_minimal(h,verbose=False):
    active=[(None,)*(2*h)]; mins=[]; negatives=set(); start=time.monotonic()
    while active:
        u=active[0]; m=witness(u); mins.append(m)
        nxt=set()
        for b in active:
            if not dominates(b,m): nxt.add(b); continue
            for i,x in enumerate(m):
                if x>1:
                    v=b[:i]+(x-1,)+b[i+1:]
                    if feasible(v): nxt.add(v)
                    else: negatives.add(v)
        active=maximize(nxt)
        if verbose and len(mins)%25==0: print(h,len(mins),len(active),len(negatives),round(time.monotonic()-start,2),flush=True)
    return sorted(mins),sorted(maximize(negatives),key=lambda u:tuple(10**99 if a is None else a for a in u))

def check_cover(mins, negs, h):
    # Independent deterministic cover replay, no witness generation.
    assert len(set(mins))==len(mins)
    assert all(len(m)==2*h and all(type(x) is int and x>=1 for x in m) for m in mins)
    assert all(len(b)==2*h and all(x is None or (type(x) is int and x>=1) for x in b) for b in negs)
    assert all(not feasible(b) for b in negs)
    active=[(None,)*(2*h)]
    for m in mins:
        assert feasible(m)
        assert all(not feasible(m[:i]+(x-1,)+m[i+1:]) for i,x in enumerate(m) if x>1)
        nxt=set()
        for b in active:
            if not dominates(b,m): nxt.add(b); continue
            for i,x in enumerate(m):
                if x>1:
                    v=b[:i]+(x-1,)+b[i+1:]
                    if not any(dominates(n,v) for n in negs): nxt.add(v)
        active=maximize(nxt)
    assert not active,active[:4]

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--check'); ap.add_argument('--output'); ap.add_argument('--h',type=int,nargs='+',default=[2,3,4]); args=ap.parse_args()
    if args.check:
        cert=json.load(open(args.check))
        assert set(cert)=={'2','3','4'}
        for k,r in cert.items():
            h=int(k); mins=list(map(tuple,r['minimal'])); negs=list(map(tuple,r['negative_boxes'])); check_cover(mins,negs,h)
            print('verified',h,len(mins),len(negs),max(max(m) for m in mins))
    else:
        cert={}
        for h in args.h:
            m,n=enumerate_minimal(h,True); check_cover(m,n,h); cert[str(h)]={'minimal':m,'negative_boxes':n}
            print('complete',h,len(m),len(n),max(max(x) for x in m),flush=True)
        if args.output: json.dump(cert,open(args.output,'w'),indent=2); print('wrote',args.output)
