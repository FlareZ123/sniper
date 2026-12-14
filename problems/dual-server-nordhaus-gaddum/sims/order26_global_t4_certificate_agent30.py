#!/usr/bin/env python3
"""Standalone exact arithmetic for the order-26 degree-five/six closure."""
from fractions import Fraction
from math import comb
import json


def C(n,k):return comb(n,k) if 0<=k<=n else 0


def probability(x,d):
    return 2*Fraction(C(d,2),C(x,2))-Fraction(C(d,4),C(x,4))


def expectation(V,x,d):
    value=(V-x)*probability(x,d)
    if x>4:value+=(x-4)*probability(x-1,d-1)
    return value


def repairs():
    schedule=[(23,14,10),(22,10,7),(21,7,5),(20,5,3),
              (19,3,2),(18,2,1),(17,1,0)]
    exceptions=[];checked=0
    for V,cap,target in schedule:
        for x in range(1,cap+1):
            checked+=1
            if x<=target:continue
            d=x-target-1
            if d<1 or V*d<4*x:continue
            assert x>=4
            e=expectation(V,x,d)
            assert e<1,(V,x,d,e)
            exceptions.append([V,x,d,str(e)])
    assert checked==42
    return {'schedule':schedule,'states':checked,'expectations':exceptions}


def split_counts():
    result=[]
    for n in (5,6):
        full=(1<<n)-1
        balanced=[a for a in range(1,full)
                  if a.bit_count()==3 and (n==5 or a<(full^a))]
        assert len(balanced)==10
        no_pairs=[m for m in range(1,full+1) if m.bit_count()>=3]
        maximum=max(sum(m&a==m or m&(full^a)==m for a in balanced) for m in no_pairs)
        assert maximum==1
        separated=[a for a in range(1,full)
                   if a.bit_count()==3 and bool(a&1)!=bool(a&2)
                   and (n==5 or a&1)]
        assert len(separated)==6
        masks=[m for m in range(1,full+1)
               if m&3 and (m==3 or m.bit_count()>=3)]
        maximum=max(sum(m&a==m or m&(full^a)==m for a in separated) for m in masks)
        assert maximum==1
        result.append({'neighborhood':n,'balanced_splits':10,
                       'separating_splits':6,'maximum_monochromatic_occurrences':1})
    return result


if __name__=='__main__':
    print(json.dumps({'repairs':repairs(),'trace_splits':split_counts()},indent=2))
