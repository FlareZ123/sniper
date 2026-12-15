#!/usr/bin/env python3
"""Exact finite/permanent gate for A68 calibrated spatial-product iteration.
Assumes native A13/A68 directed scan and prefix assertions; no float decisions."""
import argparse,re
from fractions import Fraction as F
CAP=1<<24
def read(path,t,sign):
    lines=open(path).read().splitlines()
    out=[]; P=F(1)
    for line in lines:
        if not re.search(r'\biter=\d+ ',line): continue
        d=dict(re.findall(r'(\w+)=([0-9]+(?:/[0-9]+)?)',line))
        i=int(d['iter'])
        assert i==len(out),(path,i,len(out))
        lo,hi=int(d['prefix_lo']),int(d['prefix_hi'])
        mn,mx=int(d['min']),int(d['max'])
        assert 0<lo<=hi and 0<mn<=mx<=CAP*CAP
        if i==0:
            assert mn==mx==CAP*CAP
            assert lo==hi==(19**(t-1)*(19-t))*CAP*CAP
        r=F(d['rate'])
        assert r>0
        out.append((t+i,P*F(lo if sign>0 else hi,CAP*CAP),r))
        P*=F(d['scale'])
    assert out,(path,"no native iterations")
    return out
def bounds(arr,m,sign):
    seq=[a*r**(m-k) for k,a,r in arr if k<=m]
    assert seq
    return (max if sign>0 else min)(seq)
def run(L,U,limit):
    print("best lower/upper per-arrival rates",max(x[2] for x in L),min(x[2] for x in U))
    # m<=23 is known strict from the reverse-containment theorem; do not
    # infer equality or strictness for any other m from these approximate boards.
    first=None; latest=23; permanent=None
    for m in range(24,limit+1):
        a,b=bounds(L,m,1),bounds(U,m,-1)
        if a>b:
            latest=m
        elif first is None:
            first=m
            print("first uncertified length",m,"lower/upper",float(a/b))
        # A particular pair must carry the inequality indefinitely.
        best=None
        for k,x,r in L:
            if k>m:continue
            for l,y,s in U:
                if l>m or r<s:continue
                if x*r**(m-k)>y*s**(m-l):
                    best=(k,l,r,s);break
            if best:break
        if best is not None:
            permanent=m
            print("permanent strict from",m,"anchor pair",best)
            break
    if permanent is not None and first is None:
        print("ALL LENGTHS CERTIFIED (using known m<=23 theorem)")
    elif permanent is not None:
        print("EVENTUAL ONLY; finite gap begins at",first)
    else:
        print("NO PERMANENT CERTIFICATE; last strict finite test",latest)
    return permanent is not None and first is None
if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--lower",action="append",required=True)
    p.add_argument("--upper",action="append",required=True)
    p.add_argument("--limit",type=int,default=128)
    a=p.parse_args()
    run(sum((read(x,10,1) for x in a.lower),[]),sum((read(x,11,-1) for x in a.upper),[]),a.limit)
