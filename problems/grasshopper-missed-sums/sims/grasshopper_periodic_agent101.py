#!/usr/bin/env python3
"""Exact periodic-tail certificates for grasshopper infinite barrycades.
Agent 101, 2026-12-14. Standard Python; assertions must remain enabled.
"""
import argparse
import math
import hashlib
import json

def T(n):
    return n*(n+1)//2

def cell(x):
    """Right triangular cell: T(t) <= x < T(t+1)."""
    t=(math.isqrt(8*x+1)-1)//2
    assert T(t)<=x<T(t+1)
    return t,x-T(t)

class Cover:
    def __init__(self):
        # For t < len(low), exact occupied offsets are the bits in low[t].
        # For t >= len(low), use masks[t mod len(masks)].
        self.low=[0]
        self.masks=[0]
        self.starts=[]
    @property
    def bound(self):
        return len(self.low)
    @property
    def period(self):
        return len(self.masks)
    def has(self,x):
        t,e=cell(x)
        mask=self.low[t] if t<self.bound else self.masks[t%self.period]
        return bool((mask>>e)&1)
    def add(self,prefix,period,first,max_period):
        a=len(prefix)+1
        p=len(period)
        oldp=self.period
        newp=math.lcm(oldp,p)
        if newp>max_period:
            raise RuntimeError(f"period cap: {newp}")
        pts=[cell(x) for x in prefix]
        b=max(self.bound,a,max((t+1 for t,e in pts),default=1))
        self.low.extend(self.masks[t%oldp] for t in range(self.bound,b))
        for t,e in pts:
            bit=1<<e
            assert not (self.low[t]&bit)
            self.low[t]|=bit
        for t in range(a,b):
            e=period[(t-a)%p]
            assert 0<=e<t+1
            bit=1<<e
            assert not (self.low[t]&bit)
            self.low[t]|=bit
        out=[]
        # Iterate all phases from the actual tail boundary; checks the
        # first occurrence in each phase lies within its right cell.
        for t in range(b,b+newp):
            e=period[(t-a)%p]
            assert 0<=e<t+1
            bit=1<<e
            old=self.masks[t%oldp]
            assert not (old&bit)
            out.append(old|bit)
        shift=b%newp
        if shift:
            out=out[-shift:]+out[:-shift]
        self.masks=out
        assert not self.starts or first>self.starts[-1]
        self.starts.append(first)

def certify(C,variant,max_terms,max_period):
    greedy=variant in ("greedy","precise-greedy")
    precise=variant in ("precise","precise-greedy")
    n=s=0
    k=1
    above=set()
    sums=[]
    offsets=[]
    seen={}
    def add(a):
        nonlocal n,s,k
        assert a>=k and a not in above
        if a==k:
            k+=1
            while k in above:
                above.remove(k)
                k+=1
        else:
            above.add(a)
        n+=1
        s+=a
        sums.append(s)
        offsets.append(s-T(n))
        assert offsets[-1]>=0
    if precise:
        m=1
        while C.has(m):m+=1
        add(m)
    while n<max_terms:
        # All candidate sums for a later step have right-cell index >= n+1.
        # This threshold puts them beyond every earlier exception.
        if n>=C.bound-1:
            state=(n%C.period,k-n,tuple(sorted(x-n for x in above)),s-T(n))
            if state in seen:
                n0=seen[state]
                period=offsets[n0:n]
                assert period and (n-n0)%C.period==0
                C.add(sums[:n0],period,sums[0],max_period)
                return (sums[0],n0,len(period),max(period),
                        hashlib.sha256(",".join(map(str,period)).encode()).hexdigest())
            seen[state]=n
        prevn=n
        if greedy and not C.has(s+k):
            add(k)
        else:
            q=k+1
            while q in above or C.has(s+q) or C.has(s+q+k):
                q+=1
            oldk=k
            add(q)
            add(oldk)
        # Any unused candidate smaller than the selected q has nonnegative
        # excess (distinct positive terms), and no greater excess than q.
        # Reset the cycle search if an actual prospective cell is incorrect.
        if any(offsets[j-1]>=j+1 for j in range(prevn+1,n+1)):
            seen.clear()
    raise RuntimeError(f"no certificate within {max_terms} terms; no tail asserted")

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--variant",choices=["ordinary","greedy","precise","precise-greedy"],default="ordinary")
    parser.add_argument("--rows",type=int,default=50)
    parser.add_argument("--max-terms",type=int,default=2000000)
    parser.add_argument("--max-period",type=int,default=2000000)
    args=parser.parse_args()
    assert __debug__ and args.rows>=1
    C=Cover()
    for i in range(1,args.rows+1):
        m,n0,p,e,h=certify(C,args.variant,args.max_terms,args.max_period)
        print(i,m,n0,p,e,h,flush=True)
    # First entries are strictly increasing. Every uncovered x below the
    # last first entry is therefore permanently missed by all future rows.
    missing=[x for x in range(1,C.starts[-1]) if not C.has(x)]
    print(json.dumps({"variant":args.variant,"rows":args.rows,
                      "last_first":C.starts[-1],"missing_count":len(missing),
                      "missing_first_20":missing[:20],"missing_last_10":missing[-10:],
                      "common_period":C.period,"exact_cell_cutoff":C.bound}))

if __name__=="__main__":
    main()
