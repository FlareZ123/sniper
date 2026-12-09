#!/usr/bin/env python3
"""Exact min-plus diagnostic for the mixed-radix Hanes families."""
from itertools import product
from math import gcd, prod
from check_hanes_agent7 import powers


def mixed_radix(bs):
    e=prod(bs)
    g=[e,e+1]
    B=1
    for b in bs[:-1]:
        B*=b
        g.append(2*e+B)
    assert len(g)==len(bs)+1
    return g


def theoretical_apery(bs, gens, D):
    e=gens[0]
    w=[None]*e
    hist=[0]*(sum(b-1 for b in bs)+1)
    for rs in product(*(range(b) for b in bs)):
        v=D*sum(r*g for r,g in zip(rs,gens[1:]))
        assert w[v%e] is None
        w[v%e]=v
        hist[sum(rs)]+=1
    assert None not in w
    h=[]
    total=0
    for n in hist:
        total+=n
        h.append(total)
    return w,h


def main():
    source=target=rows=0
    for k in (2,3,4):
        for bs in product(range(3,6),repeat=k):
            if prod(bs)>400:
                continue
            g=mixed_radix(bs)
            e=g[0]
            r,h,vals=powers(g)
            w,_=theoretical_apery(bs,g,1)
            assert r==e-1 and vals[0]==w,(bs,g,r)
            source+=1
            rows+=len(vals)
            for D in (2,3,4,5):
                if gcd(e,D)!=1:
                    continue
                sg=[e]+[D*a for a in g[1:]]
                sr,sh,svals=powers(sg)
                w,expected_h=theoretical_apery(bs,g,D)
                assert svals[0]==w and sh==expected_h and sr==sum(b-1 for b in bs), (bs,D,sr,sh)
                target+=1
                rows+=len(svals)
    print('mixed-radix PASS',source,'source rings,',target,'scaled target rings,',rows,'exact power rows')


if __name__=='__main__':
    main()
