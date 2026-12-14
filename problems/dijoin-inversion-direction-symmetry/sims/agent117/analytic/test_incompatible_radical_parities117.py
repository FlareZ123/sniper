#!/usr/bin/env python3
"""One focused exact diagnostic of the all-incompatible diagonal theorem."""
from random import Random
from itertools import permutations
from collections import Counter
from common_kernel_probe117 import parameters
from literal_radical_rank117 import pullback_data
from oo_radical_parities117 import incompatible_component_parities

def verify(pi,mask,counts):
    N=len(pi);d,r,a,s,l,o,cat,C=parameters(pi,mask)
    if (cat=='se' and o==0) or (cat=='oo' and o==2):return
    bits,cc,oo,ll=incompatible_component_parities(pi,mask)
    assert (cc,oo,ll)==(cat,o,l)
    data=pullback_data(pi,mask);predicted=sum(bit for _,bit,_ in bits)
    assert len(bits)==r,(pi,mask,cat,o,l,r,bits)
    assert predicted==data['cR'],('rank',pi,mask,(d,r,a,s,l,o,cat,C),bits,predicted,data['cR'])
    assert data['alternating']==(predicted==0),('type',pi,mask,bits,data)
    rev,_,_,_=incompatible_component_parities(tuple(reversed(pi)),mask^((1<<N)-1))
    names={'b','k'}
    assert sorted(x for x in bits if x[0] not in names)==sorted(x for x in rev if x[0] not in names)
    for name in names:
        original=[bit for nn,bit,k in bits if nn==name];reverse=[bit for nn,bit,k in rev if nn==name]
        if original:assert original[0]+reverse[0]==1
    counts[cat]+=1

if __name__=='__main__':
    counts=Counter()
    for pi in permutations(range(6)):
        for mask in range(64):verify(pi,mask,counts)
    print('PASS exhaustive N6 all incompatible categories',dict(counts),'total',sum(counts.values()),flush=True)
    rng=Random(11772026)
    for N in (8,12,20):
        for _ in range(1000):verify(tuple(rng.sample(range(N),N)),rng.randrange(1<<N),counts)
        print('PASS random N',N,'cumulative',dict(counts),'total',sum(counts.values()),flush=True)
