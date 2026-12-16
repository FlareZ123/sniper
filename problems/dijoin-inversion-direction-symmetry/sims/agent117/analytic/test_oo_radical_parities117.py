#!/usr/bin/env python3
"""Focused literal test of the incompatible-oo radical diagonal formula."""
from random import Random
from itertools import permutations
from common_kernel_probe117 import parameters
from literal_radical_rank117 import pullback_data
from oo_radical_parities117 import component_parities

def verify(pi,mask):
    N=len(pi);d,r,a,s,l,o,cat,C=parameters(pi,mask)
    if cat!='oo' or o<4:return False
    bits=component_parities(pi,mask);data=pullback_data(pi,mask)
    predicted=sum(bit for _,bit,_ in bits)
    assert len(bits)==r==l-o+2,(pi,mask,len(bits),r,l,o)
    assert predicted==data['cR'],('rank',pi,mask,(d,r,a,s,l,o,cat,C),bits,predicted,data['cR'])
    assert data['alternating']==(predicted==0),('type',pi,mask,bits,data)
    rev=component_parities(tuple(reversed(pi)),mask^((1<<N)-1))
    assert sorted(x for x in bits if x[0]!='b')==sorted(x for x in rev if x[0]!='b')
    assert sum(bit for name,bit,k in bits if name=='b')+sum(bit for name,bit,k in rev if name=='b')==1
    return True

if __name__=='__main__':
    total=sum(verify(pi,mask) for pi in permutations(range(6)) for mask in range(64))
    print('PASS exhaustive N6 incompatible oo forms',total,flush=True)
    rng=Random(11762026)
    for N in (8,12,20):
        count=0
        for _ in range(5000):
            pi=tuple(rng.sample(range(N),N));mask=rng.randrange(1<<N)
            count+=verify(pi,mask)
        total+=count
        print('PASS random N',N,'incompatible oo forms',count,'cumulative',total,flush=True)
