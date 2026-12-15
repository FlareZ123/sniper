#!/usr/bin/env python3
"""Exact necessary individual-sheet first-digit cube compatibility.
Drop slotwise integrality of the trace, retain all real sheet cube facets.
"""
from fractions import Fraction as F
from itertools import combinations
from math import gcd
G=((1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1))
def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def norms():
    out=set()
    for a,b in combinations(G,2):
        n=cross(a,b); d=gcd(*n)
        if d:
            if next(x for x in n if x)!=abs(next(x for x in n if x)):d=-d
            out.add(tuple(x//d for x in n))
    return sorted(out)
N=norms()
def eliminate(rows,j):
    pos=[r for r in rows if r[j]>0];neg=[r for r in rows if r[j]<0]
    result=[r for r in rows if r[j]==0]
    for p in pos:
        for n in neg:
            r=tuple(-n[j]*x+p[j]*y for x,y in zip(p,n))
            d=gcd(*r)
            if d:r=tuple(x//d for x in r)
            result.append(r)
    # Deduplicate directions retaining strongest upper bound.
    out={}
    for r in result:
        a=r[:-1];b=r[-1];d=gcd(*a)
        if not d:
            if b<0:return [(0,0,0,-1)]
            continue
        a=tuple(x//d for x in a);b=F(b,d)
        out[a]=min(out.get(a,b),b)
    return [tuple(x*b.denominator for x in a)+(b.numerator,) for a,b in out.items()]
def alpha3_interval(d3,d7,T):
    # N is the B-sheet at first lower 3-rank, C is opposite.
    # A60 norm gate: if 3|T|<49, 7 cannot be private on C, hence its
    # entire coatom lower tail is diagonal A on N (digit 15).
    if abs(3*T)<49 and d7==30:return None
    rows=[];d=(d3,21,d7)
    for n in N:
        b=4*sum(abs(dot(n,g)) for g in G)
        lo=max(-b,dot(n,d)-b);hi=min(b,dot(n,d)+b)
        rows.extend([n+(hi,),tuple(-x for x in n)+(-lo,)])
    lo7,hi7=(15,15) if d7==30 or abs(3*T)<49 else (0,15)
    rows += [(0,1,0,16),(0,-1,0,-5),(0,0,1,hi7),(0,0,-1,-lo7)]
    rows=eliminate(eliminate(rows,2),1)
    lo,hi=F(-16),F(16)
    for a,b,c,z in rows:
        assert not b and not c
        if a>0:hi=min(hi,F(z,a))
        elif a<0:lo=max(lo,F(z,a))
        elif z<0:return None
    return (lo,hi) if lo<=hi else None
if __name__=='__main__':
    print('normals',N)
    for T,d3,d7 in [(-31,-9,15),(-22,-3,15),(-19,-7,15),(-19,-5,15),(-19,-3,15),(-19,-1,15),(-16,1,15),(-13,3,15),(11,19,15),(17,19,15),(17,21,30),(17,23,30)]:print(T,d3,d7,alpha3_interval(d3,d7,T))
