#!/usr/bin/env python3
"""Exact shifted alignment theorem and small exhaustive replay."""
import argparse
import itertools as it
from collections import defaultdict

def boxed_mixed(p, split):
    n = len(p)
    for i, j, k, l in it.combinations(range(n), 4):
        a, b, c, d = (p[t] for t in (i,j,k,l))
        if b <= split < c and b < a < d < c:
            if sum(b <= p[t] <= c for t in range(i,l+1)) == 4:
                return True
    return False

def boxed(p):
    n = len(p)
    for i,l in it.combinations(range(n),2):
        a,d=p[i],p[l]
        if a>=d:continue
        inside=range(i+1,l)
        j=max((j for j in inside if p[j]<a),default=-1,key=p.__getitem__)
        k=min((k for k in inside if p[k]>d),default=-1,key=p.__getitem__)
        if 0<=j<k and sum(p[j]<=p[t]<=p[k] for t in range(i,l+1))==4:
            return True
    return False

def shape(p, extremum):
    if not p:return ()
    i=extremum(range(len(p)),key=p.__getitem__)
    return shape(p[:i],extremum),shape(p[i+1:],extremum)

def constraints(p,q):
    """Return forbidden flip rows and directed implications (0-based)."""
    m=len(p)
    assert m==len(q) and shape(p[:-1],max)==shape(q[1:],min)
    prev=[];stack=[]
    for r,x in enumerate(q):
        while stack and q[stack[-1]]>x:stack.pop()
        prev.append(stack[-1] if stack else -1)
        stack.append(r)
    nex=[m]*m;stack=[]
    for r in reversed(range(m)):
        x=p[r]
        while stack and p[stack[-1]]<x:stack.pop()
        nex[r]=stack[-1] if stack else m
        stack.append(r)
    no=set();imp=set()
    for r in range(1,m-1):
        if prev[r]>=0 and q[prev[r]]<q[r+1]<q[r]:
            if p[r+1]<p[r]:no.add(r)
            else:imp.add((r,r+1))
        if nex[r]<m and p[nex[r]]>p[r-1]>p[r]:
            if q[r-1]>q[r]:no.add(r)
            else:imp.add((r,r-1))
    return no,imp

def allowed(s,no,imp):
    return all(not (s>>r&1) for r in no) and all(not (s>>r&1) or (s>>t&1) for r,t in imp)

def shuffle(p,q,s):
    m=len(p);out=[]
    for i,(a,b) in enumerate(zip(p,q)):
        out.extend((a,m+b) if s>>i&1 else (m+b,a))
    return out

def mixed_fast(p,split):
    n = len(p)
    for i,l in it.combinations(range(n),2):
        a,d=p[i],p[l]
        if a>=d:continue
        inside=range(i+1,l)
        j=max((j for j in inside if p[j]<a),default=-1,key=p.__getitem__)
        k=min((k for k in inside if p[k]>d),default=-1,key=p.__getitem__)
        if 0<=j<k and p[j]<=split<p[k] and sum(p[j]<=p[t]<=p[k] for t in range(i,l+1))==4:return True
    return False

def count_masks(m,no,imp):
    # Path-DP for adjacent implications, independent of exact mixed oracle.
    old=[1, int(0 not in no)] if m else [1,0]
    for r in range(1,m):
        new=[0,0]
        for a,b in it.product(range(2),repeat=2):
            if b and r in no:continue
            if a and not b and (r-1,r) in imp:continue
            if b and not a and (r,r-1) in imp:continue
            new[b]+=old[a]
        old=new
    return sum(old)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-m',type=int,default=5);ap.add_argument('--all',action='store_true',help='allow arbitrary (not necessarily avoiding) bands');args=ap.parse_args()
    for m in range(1,args.max_m+1):
        ps=[p for p in it.permutations(range(1,m+1)) if args.all or not boxed(p)]
        by=defaultdict(list)
        for q in ps:by[shape(q[1:],min)].append(q)
        pairs=masks=valid=literal=0;min_valid=1<<m
        for p in ps:
            for q in by[shape(p[:-1],max)]:
                no,imp=constraints(p,q);pairs+=1;cnt=0
                for s in range(1<<m):
                    seq=shuffle(p,q,s);w=allowed(s,no,imp);v=not mixed_fast(seq,m)
                    assert w==v,(p,q,s,no,imp,seq)
                    if m<=4:
                        assert v==(not boxed_mixed(seq,m));literal+=1
                    cnt+=w;masks+=1
                assert cnt==count_masks(m,no,imp)
                valid+=cnt;min_valid=min(min_valid,cnt)
        print(f'm={m} bands={len(ps)} pairs={pairs} masks={masks} valid={valid} min={min_valid} literal={literal} PASS',flush=True)
if __name__=='__main__':main()
