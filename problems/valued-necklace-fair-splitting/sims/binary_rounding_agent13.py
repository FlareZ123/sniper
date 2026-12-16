#!/usr/bin/env python3
"""Finite diagnostics for binary support rounding, not the proof."""
from fractions import Fraction as F
from itertools import permutations, product
from random import Random
from math import floor, ceil

def feasible(x, colors, values, bounds):
    t=len(x[0]); k=max(colors)+1
    groups=[[b for b,c in enumerate(colors) if c==j] for j in range(k)]
    opts=[]
    for group in groups:
        assert len(group)==t
        opts.append([p for p in permutations(range(t)) if all(x[b][i]>0 for b,i in zip(group,p))])
    for p in product(*opts):
        high=[0]*t
        for group,perm in zip(groups,p):
            for b,i in zip(group,perm): high[i]+=values[b]
        if all(lo<=h<=hi for h,(lo,hi) in zip(high,bounds)):
            return True
    return False

def diagnostic():
    rng=Random(13981); cases=0
    for t in (2,3):
        for k in range(1,6):
            for _ in range(100):
                colors=[c for c in range(k) for _ in range(t)]
                rng.shuffle(colors)
                x=[[F(0)]*t for _ in colors]
                n=len(colors); weights=[rng.randrange(1,6) for _ in range(rng.randrange(2,7))]
                for w in weights:
                    for c in range(k):
                        p=list(range(t)); rng.shuffle(p)
                        for b,i in zip((b for b,j in enumerate(colors) if j==c),p):
                            x[b][i]+=F(w,sum(weights))
                v=[rng.randrange(2) for _ in colors]
                h=[sum(x[b][i]*v[b] for b in range(n)) for i in range(t)]
                assert feasible(x,colors,v,[(floor(a),ceil(a)) for a in h])
                cases+=1
    print('PASS',cases,'binary support rounding cases')

def obstruction_t4():
    t=4
    cycles=[[(1,0,3),(1,1,2),(0,2,0),(0,3,1)],
            [(1,0,1),(1,2,3),(0,1,2),(0,3,0)]]
    x=[]; colors=[]; vals=[]
    for c,cy in enumerate(cycles):
        for v,a,b in cy:
            row=[F(0)]*t; row[a]=row[b]=F(1,2)
            x.append(row); colors.append(c); vals.append(v)
    assert all(sum(x[b][i] for b,c in enumerate(colors) if c==j)==1 for i in range(t) for j in range(2))
    assert all(sum(x[b][i]*vals[b] for b in range(len(x)))==1 for i in range(t))
    assert not feasible(x,colors,vals,[(1,1)]*t)
    print('PASS t=4 literal two-cycle support obstruction')

if __name__=='__main__':
    diagnostic(); obstruction_t4()
