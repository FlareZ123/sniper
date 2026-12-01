#!/usr/bin/env python3
"""Exact counterexamples to real ungauged weighted finite-third inequality."""
from collections import defaultdict, Counter
from itertools import product
from math import prod

# Symbolic local labels: P=(X,Y,C), Q=(Y,X,C), U=(1,1,1),
# R=(8,5,7), S=(5,8,7). Every row is in increasing y order.
PATTERN=('URSQ','PQQQ','QPPQ','QSQP')

def arr(X,Y,C):
    weights={'P':(X,Y,C),'Q':(Y,X,C),'U':(1,1,1),
             'R':(8,5,7),'S':(5,8,7)}
    return [[weights[s] for s in row] for row in PATTERN]

def rows(u, w, table):
    # Each row has a chosen incoming horizontal seam bit. Generate outputs
    # by local conservation, rather than scanning all output masks.
    for s in (0,1):
        def go(i,h,v,k):
            if i==w:
                if h==s:
                    yield v,s,k
                return
            x=(u>>i)&1
            for y in (0,1):
                nh=h+x-y
                if nh in (0,1):
                    typ=2 if x!=y else int(h==x)
                    q=table[i][typ]
                    if q: yield from go(i+1,nh,v|(y<<i),k*q)
        yield from go(0,s,0,1)

def counts(a):
    h,w=len(a),len(a[0]); n=1<<w
    trs=[[list(rows(u,w,row)) for u in range(n)] for row in a]
    Z=Z3=0
    for u in range(n):
        dp={(u,0):1}
        for tr in trs:
            nd=defaultdict(int)
            for (v,t),count in dp.items():
                for vv,s,q in tr[v]: nd[vv,(t+s)%3]+=count*q
            dp=nd
        Z+=sum(dp.get((u,t),0) for t in range(3))
        if (2*u.bit_count()-w)%3==0:
            Z3+=dp.get((u,2*h%3),0)
    return Z,Z3

def transpose(a): return [list(row) for row in zip(*a)]
def pad_rows(a):
    w=len(a[0]); return a+[[(0,1,1)]*w,[(1,0,1)]*w]
def pad_cols(a): return transpose(pad_rows(transpose(a)))

def check_shifts():
    total=0
    for w in range(2,13):
        n=1<<w; mask=n-1
        for u in range(n):
            p=list(rows(u,w,[(0,1,1)]*w))
            assert p==[(((u<<1)&mask)|(u>>(w-1)),u>>(w-1),1)]
            v,s,q=p[0]
            assert list(rows(v,w,[(1,0,1)]*w))==[(u,1-s,1)]
            total+=1
    return total

def main():
    assert counts(arr(1,0,1))==(22848,7488)
    assert all(c*c==a*a+b*b-a*b for a,b,c in sum(arr(833,33,817),[]))
    pos=arr(833,33,817)
    z,z3=counts(pos)
    assert (z,z3)==(2468814565039108777417712557704019253232,
                    822761857385488490694870200159090438304)
    D=3*z3-z
    assert D==-528992882643305333101957226747938320
    assert 2*prod(a-b for a,b,c in sum(pos,[]))==0
    for a in [pad_rows(pos),pad_cols(pos),pad_cols(pad_rows(pos))]:
        assert counts(a)==(z,z3)
    print('PASS 4x4 zero-boundary and strictly positive counts; D =',D)
    print('PASS 4x6, 6x4, 6x6 padded counts; inverse shifts on',check_shifts(),'states')
if __name__=='__main__': main()
