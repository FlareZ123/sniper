#!/usr/bin/env python3
"""Exact certificate for a perfect convex polyiamond partition of a regular hexagon.
All coordinates are rational axial coordinates, unit side length normalized to 1.
No external dependencies. Run with Python 3.9+.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
import json
from pathlib import Path

A = Q(3, 16)
C = Q(1, 4)

def rect(x0, x1, y0, y1):
    return [(x0,y0),(x1,y0),(x1,y1),(x0,y1)]

def translate(poly, x, y):
    return [(a+x,b+y) for a,b in poly]

def area2(poly):
    return sum(x*v-y*u for (x,y),(u,v) in zip(poly,poly[1:]+poly[:1]))

def positive(poly):
    return poly if area2(poly)>0 else list(reversed(poly))

def peel(first):
    """Partition 1 x 5/4 parallelogram with top-right corner of size 1/4 removed."""
    w,h=Q(1),Q(5,4)
    x=y=Q(0)
    pieces=[]
    direction=first
    for k in range(12):
        if direction==0:
            d=A/(2*h)
            assert w-d>C
            pieces.append(rect(x,x+d,y,y+h))
            x+=d; w-=d
        else:
            d=A/(2*w)
            assert h-d>C
            pieces.append(rect(x,x+w,y,y+d))
            y+=d; h-=d
        direction^=1
        assert 2*w*h-C*C==(12-k)*A
    pieces.append(translate([(Q(0),Q(0)),(w,Q(0)),(w,h-C),(w-C,h),(Q(0),h)],x,y))
    return pieces,(w,h)


def construction():
    # Six pieces in the 3/4-square (axial coordinates; physically a rhombus).
    rh=[rect(Q(0),Q(1,8),Q(0),Q(3,4)),
        rect(Q(1,8),Q(3,4),Q(0),Q(3,20)),
        [(Q(3,4),Q(3,20)),(Q(3,4),Q(1,4)),(Q(1,2),Q(1,2)),(Q(11,28),Q(1,2)),(Q(11,28),Q(3,20))],
        rect(Q(1,8),Q(11,28),Q(3,20),Q(1,2)),
        rect(Q(1,8),Q(1,2),Q(1,2),Q(3,4)),
        [(Q(3,4),Q(1,4)),(Q(3,4),Q(3,4)),(Q(1,2),Q(3,4)),(Q(1,2),Q(1,2))]]
    p,w1=peel(0); q,w2=peel(1)
    maps=[lambda x,y:(x+y-Q(3,4),1-y),lambda x,y:(-x,x+y-1),lambda x,y:(x,y-1)]
    groups=[rh,p,q]
    result=[positive([f(x,y) for x,y in poly]) for g,f in zip(groups,maps) for poly in g]
    return result,groups,(w1,w2)


def edge_signature(poly):
    lengths=[]
    for (x,y),(u,v) in zip(poly,poly[1:]+poly[:1]):
        dx,dy=u-x,v-y
        assert (dx==0 or dy==0 or dx+dy==0) and (dx or dy), (dx,dy)
        lengths.append(max(abs(dx),abs(dy)))
    return tuple(sorted(lengths))


def bounds(poly):
    xx=[x for x,y in poly]; yy=[y for x,y in poly];zz=[x+y for x,y in poly]
    return min(xx),max(xx),min(yy),max(yy),min(zz),max(zz)


def convex(poly):
    return all((b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0])>0
               for a,b,c in zip(poly,poly[1:]+poly[:1],poly[2:]+poly[:2]))


def separated(b,c):
    return any(b[i+1]<=c[i] or c[i+1]<=b[i] for i in (0,2,4))


def verify():
    polys,groups,final=construction()
    assert len(polys)==32
    bs=[];sigs=[]
    for poly in polys:
        assert convex(poly)
        assert area2(poly)==A
        sigs.append(edge_signature(poly))
        b=bounds(poly);bs.append(b)
        assert all(-1<=v<=1 for v in b)
        x0,x1,y0,y1,z0,z1=b
        w,h=x1-x0,y1-y0
        a,d=x1+y1-z1,z0-x0-y0
        assert 0<=a<=min(w,h) and 0<=d<=min(w,h)
        assert 2*w*h-a*a-d*d==A
    assert len(set(sigs))==32
    assert all(separated(b,c) for b,c in combinations(bs,2))
    assert sum(map(area2,polys))==6
    N=lcm(*(x.denominator for p in polys for v in p for x in v))
    assert N>0 and A*N*N==int(A*N*N)
    scaled=[[(int(x*N),int(y*N)) for x,y in p]for p in polys]
    assert all(area2(p)==A*N*N for p in scaled)
    assert len(set(map(edge_signature,scaled)))==32
    print('PERFECT PARTITION',len(polys),'side',N,'tile area',int(A*N*N),'pairs',len(list(combinations(bs,2))))
    print('terminal dimensions',final)
    print('rectangle longest sides (four + twelve + twelve):')
    rectangle_groups=[[groups[0][i] for i in (0,1,3,4)],groups[1][:-1],groups[2][:-1]]
    for g in rectangle_groups:
        print(', '.join(str(max(edge_signature(p))) for p in g))
    long_sides=sorted(max(edge_signature(p)) for g in rectangle_groups for p in g)
    assert len(set(long_sides))==28
    print('strictly increasing longest sides:', ' < '.join(map(str,long_sides)))
    return N,polys,scaled,bs,sigs

if __name__=='__main__':
    N,polys,scaled,bs,sigs=verify()
    if len(__import__('sys').argv)>1:
        out={'n':N,'area':int(A*N*N),'vertices':scaled,'bounds':[[int(x*N) for x in b]for b in bs],
             'edge_lengths':[[int(x*N) for x in s]for s in sigs]}
        Path(__import__('sys').argv[1]).write_text(json.dumps(out,indent=2)+'\n')
