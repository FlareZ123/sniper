#!/usr/bin/env python3
"""Exact rational certificate and vertex coverage for finite tensor groups.
Only Python standard library. Read the literal data from the sibling Lean file.
"""
from ast import literal_eval
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
import re


def halfspaces(r):
    return [[1,0,0,0,0],[0,1,0,0,0],[0,0,1,0,0],[0,0,-4,0,-1],
            [0,0,0,1,0],[0,0,1,-1,0],[r,0,2,0,1],[-1,0,-2,0,-1],
            [0,-1,1,0,0],[1,-2,0,0,0],[r,2*r,0,0,1],[0,r,0,-1,0],
            [0,-2,1,1,0],[r,-2*r,4,0,1],[-1,-2,-2,2,-1],[-1,2,-2,-2,-1]]

H5 = [[1,0,0,0,0],[0,1,0,0,0],[0,0,1,0,0],[0,0,-4,0,-1],
      [0,0,0,1,0],[0,0,1,-1,0],[30,0,14,0,7],[-20,0,-26,0,-13],
      [0,-20,6,7,0],[0,5,0,-1,0],[5,10,0,0,1],[-20,-40,-24,24,-13],
      [5,-10,4,0,1],[-20,40,-28,-24,-13],[30,180,0,-28,7],[-20,-120,0,52,-13],
      [30,60,21,-21,7],[-1,-2,-2,2,-1],[-1,2,-2,-2,-1],[0,30,1,-8,0],
      [30,-60,32,-4,7],[-20,40,-26,-26,-13]]


def solve4(rows):
    m = [list(map(Q, row)) for row in rows]
    for i in range(4):
        pivot = next((j for j in range(i, 4) if m[j][i]), None)
        if pivot is None:
            return None
        m[i], m[pivot] = m[pivot], m[i]
        v = m[i][i]
        m[i] = [x/v for x in m[i]]
        for j in range(4):
            if i != j:
                c = m[j][i]
                m[j] = [x-c*y for x,y in zip(m[j],m[i])]
    return tuple(row[-1] for row in m)


def vertices(H):
    found = set()
    for rows in combinations(H,4):
        v = solve4(rows)
        if v is not None and all(sum(x*y for x,y in zip(h,v)) >= h[-1] for h in H):
            found.add(v)
    return found


def moment(xs,center):
    def p(i,j): return sum(x**i*y**j for x,y in xs)
    U,V=p(2,0),p(0,2)
    t=U+V
    a,b,c=p(4,0),p(0,4),p(2,2)
    A,B=p(6,0)+p(0,6),p(4,2)+p(2,4)
    C,D=U*a+V*b-A,V*a+U*b-B
    E,F=t*c-B,(p(3,1)+p(1,3))*p(1,1)-B
    if center:
        raw=[U**3+V**3,U*a+V*b,p(3,0)**2+p(0,3)**2,A,B,t*c,
             p(1,1)*(p(3,1)+p(1,3)),V*a+U*b,p(3,0)*p(1,2)+p(0,3)*p(2,1),
             p(2,1)**2+p(1,2)**2,U**2*V+V**2*U,t*p(1,1)**2]
    else:
        G=Q(U**3+V**3-3*(U*a+V*b)+2*A,6)
        H=Q(V*(U**2-a)+U*(V**2-b),2)-t*c+B
        I=Q(t*(p(1,1)**2-c),2)-F
        raw=[A,B,C,D,E,F,G,H,I]
    return tuple(Q(x,t**3) for x in raw)


def target(r,v,center):
    a,b,u,s=v
    c,d,e=(1-2*u-a)/2,u-b,(s-b)/2
    if center:
        return (48-96*u,24*a-96*u/5+Q(48,5),18*a+36*u/5-Q(18,5),24*a,
                8*a/5+96*b/5,32*b+Q(8,5),2*a+12*b+48*s/5,8*a+96*u/5,
                12*b-12*u/5,2*a+16*b-16*s/5+4*u/5-Q(2,5),32*u+8,32*s+2)
    return (30*a,2*a+24*b,2*(r-1)*a+24*c,2*(r-1)*a+24*d,
            4*(r-1)*b+4*(c+d),24*e,2*(r-2)*c,2*(r-2)*c+4*(r-2)*d,4*(r-2)*e)


def check(rows,r,center):
    seen=set(); atoms=0
    for h,*ats in rows:
        assert len(h)==9 and h[0]==r and all(y>0 for y in h[2::2])
        v=tuple(Q(x,y) for x,y in zip(h[1::2],h[2::2]))
        assert v not in seen; seen.add(v)
        tt=target(r,v,center)
        z=[Q(0)]*len(tt)
        for wn,wd,*rest in ats:
            assert wn>0 and wd>0 and len(rest)%2==0 and 0<len(rest)<=2*r
            xs=list(zip(rest[::2],rest[1::2]))
            assert any(x or y for x,y in xs)
            if center:
                assert len(xs)==5 and sum(x for x,y in xs)==sum(y for x,y in xs)==0
            for i,m in enumerate(moment(xs,center)):
                z[i]+=Q(wn,wd)*m
            atoms+=1
        assert tuple(z)==tt,(r,v,z,tt)
    actual=vertices(H5 if center else halfspaces(r))
    assert seen==actual,(r,actual-seen,seen-actual)
    print(('centered' if center else 'signed'),r,'vertices',len(seen),'atoms',atoms)
    return len(seen),atoms


def main():
    source=Path(__file__).with_name('FiniteTensorAgent61.lean').read_text()
    def data(name):
        return literal_eval(re.search(r'def '+name+r' : List Encoded := (\[.*?\])\n\n',source,re.S).group(1))
    results=[check(data('rows'+str(r)),r,False) for r in range(2,9)]
    results.append(check(data('centeredRows'),5,True))
    print('PASS:',sum(v for v,a in results),'vertices;',sum(a for v,a in results),'positive atoms')

if __name__=='__main__': main()
