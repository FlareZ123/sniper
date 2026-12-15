#!/usr/bin/env python3
"""Finite combinatorial and exact arithmetic checks for the two-coordinate family.
The all-orders combinatorial proof is in two-exact-coordinates-agent112.md.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb

K = (-8,-9,-10,-11,-12,-13,1,-7)
A = (1,1,1,1,1,1,3,3)
Y = (-8,3,-5,-7,6,4,1,2)
B = (-2,1,0,0,0,0,0,1)

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def locations(m):
    z=[(F(m+1,2)+F(m*k,27)+F(a,2), F(m,2)+F(m*y,576)+b)
       for k,a,y,b in zip(K,A,Y,B)]
    assert all(x.denominator==y.denominator==1 for x,y in z)
    return [(int(x),int(y)) for x,y in z]

def bands(m):
    return [(a,b) for i,j in locations(m)
            for a,b in ((i,i),(m+1-i,m+1-i),(j,j+1),(m-j,m-j+1))]

def raw(m,i,j):
    u=F(2*i-m-1,2);v=F(2*j-m,2)
    return 2*m*(m-1)*u*v+2*u*u-F((m-1)**2,2)

def coords(m):
    return [(r*m+c,c*m+m-r-1) for r in range(m) for c in range(m)]

def orbit(m,i,j):
    a=(i-1,j-1);b=(i-1,j);pairs=[]
    for _ in range(4):
        pairs.append(tuple(sorted((a[0]*m+a[1],b[0]*m+b[1]))))
        a=(a[1],m-1-a[0]);b=(b[1],m-1-b[0])
    return pairs

def changed(m,pairs):
    q=coords(m)
    for a,b in pairs:
        x,y=q[a];z,w=q[b]
        if a//m==b//m:
            q[a]=(z,y);q[b]=(x,w)
        else:
            assert a%m==b%m
            q[a]=(x,w);q[b]=(z,y)
    return q

def target(q,S):
    a,b,c,d=(q[t][1] for t in sorted(S,key=lambda t:q[t][0]))
    return (int(b<a<d<c),int(c<d<a<b))

def actual_delta(m,pairs):
    p=coords(m);q=changed(m,pairs);n=m*m;d=[0,0];seen=set()
    for a,b in pairs:
        for c,e in combinations((t for t in range(n) if t!=a and t!=b),2):
            S=tuple(sorted((a,b,c,e)))
            if S in seen:continue
            seen.add(S);v=target(p,S);w=target(q,S)
            for k in range(2):d[k]+=w[k]-v[k]
    return tuple(d)

def main():
    assert [dot(K,K),dot(K,A),dot(A,A),dot(K,Y),dot(K,B),dot(A,Y),dot(A,B)]==[729,-81,24,27,0,2,2]
    # The intervals are affine in t=m/1728. Prove disjointness and inclusion
    # for every integer t>=1 by checking intercept-at-one and slope gaps.
    b1=bands(1728);b2=bands(3456)
    order=sorted(range(len(b1)),key=lambda k:b1[k][0])
    for k in order:
        l,h=b1[k];l2,h2=b2[k]
        assert 1<=l<=h<=1728 and 0<=l2-l<=h2-h<=1728
    for p,q in zip(order,order[1:]):
        assert b1[p][1]<b1[q][0]
        assert b2[p][1]-b1[p][1]<=b2[q][0]-b1[q][0]
    for m in (1728,3456,17280):
        assert sum(raw(m,i,j) for i,j in locations(m))-8==F(m*m*(m*m-1),288)
    trials=0
    for m in range(2,7):
        p=coords(m)
        v=[0,0]
        for S in combinations(range(m*m),4):
            a,b=target(p,S);v[0]+=a;v[1]+=b
        assert v==[comb(m+1,4)*comb(m+2,4)]*2
        for i in range(1,m+1):
            for j in range(1,m):
                d=actual_delta(m,orbit(m,i,j)[:1]);assert 2*sum(d)==raw(m,i,j)
                trials+=1
    # A full rotation orbit and two disjoint orbits; test every affected
    # four-set rather than the cubic/quartic-size unaffected population.
    for m,L in [(8,[(1,3)]),(14,[(1,3),(2,5)])]:
        pairs=[p for i,j in L for p in orbit(m,i,j)]
        assert len({k for p in pairs for k in p})==2*len(pairs)
        d=actual_delta(m,pairs)
        expected=sum(raw(m,i,j) for i,j in L)-len(L)
        assert d==(expected,expected),(m,L,d,expected)
        q=changed(m,pairs);pts=set(q);n=m*m
        assert all((y,n-1-x) in pts for x,y in pts)
    print(f'PASS: exact moments and affine band separation; {trials} single swaps; 2 full-orbit tests')

if __name__=='__main__':main()
