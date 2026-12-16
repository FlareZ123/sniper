#!/usr/bin/env python3
"""Verify low-genus endpoint classification and affine residue templates."""
from fractions import Fraction
from math import gcd,lcm
from heapq import heappush,heappop
import argparse

def apery(m,p,q):
    """Minimum positive weight path in Z/m with steps p and q."""
    assert m>0 and p>0 and q>0 and gcd(gcd(m,p),q)==1
    dist=[None]*m;dist[0]=0;heap=[(0,0)]
    while heap:
        w,r=heappop(heap)
        if w!=dist[r]:continue
        for step in (p,q):
            v=(r+step)%m;z=w+step
            if dist[v] is None or z<dist[v]:
                dist[v]=z;heappush(heap,(z,v))
    assert all(x is not None and x%m==i for i,x in enumerate(dist))
    return dist

def genus(m,p,q):
    return sum((w-r)//m for r,w in enumerate(apery(m,p,q)))

def total(d,u,v):
    assert 1<=u and 1<=v and u+v<d and gcd(gcd(u,v),d)==1
    return genus(u,d-v,d)+genus(v,d-u,d)

def low(d,u,v):
    """Predicted genus, None denotes G>d. The theorem assumes d>=23."""
    assert d>=23 and gcd(gcd(u,v),d)==1 and u+v<d
    u,v=sorted((u,v))
    if u==1:
        if v==1:return 0
        if v==2:return (d-1)//2
        if v==3:return (d-2,d-1,(2*d-4)//3)[d%3]
        if v==4 and d%4 in (2,3):return d-2
    if u==v==2 and d%2:return d-3
    return None

def template(m,v,d):
    """Lexicographic (minimum length, maximum cheap count) path statistics.
    Only residues of d,v mod m enter. No growing weights or sums.
    """
    assert gcd(gcd(m,v),d)==1
    ell=[None]*m;cheap=[None]*m
    ell[0]=cheap[0]=0;front=[0];t=0
    while front:
        nxt=[]
        for r in front:
            for k,step in ((1,d-v),(0,d)):
                s=(r+step)%m
                if ell[s] is None:
                    ell[s]=t+1;cheap[s]=cheap[r]+k;nxt.append(s)
                elif ell[s]==t+1:
                    cheap[s]=max(cheap[s],cheap[r]+k)
        t+=1;front=nxt
    assert all(x is not None and x<m for x in ell)
    return Fraction(sum(ell),m), Fraction(sum(cheap),m)

def affine(d,u,v):
    L,X=template(u,v,d);R,Y=template(v,u,d)
    return L+R, v*X+u*Y+Fraction(u+v-2,2)

def lower_average(m):
    """Smallest possible mean length given at most j+1 count vectors of length j."""
    n=m;j=0;s=0
    while n:
        take=min(n,j+1);s+=take*j;n-=take;j+=1
    return Fraction(s,m)

def coefficients(C):
    """Exact sufficient endpoint cap for G<=C*d and large d, integer C>=0."""
    K=(4*C+3)*(4*C+4)
    for u in range(1,K+1):
        for v in range(u,K+1):
            if lower_average(u)+lower_average(v)>C:continue
            for r in range(lcm(u,v)):
                if gcd(gcd(u,v),r)!=1:continue
                slope,offset=affine(r,u,v)
                if slope<=C:yield u,v,r,lcm(u,v),slope,offset

def bit_genus(d,u,v):
    h=d-2;B=1
    for _ in range(h):B|=(B<<u)|(B<<(d-v))|(B<<d)
    return h*d+1-B.bit_count()

def test(D=110):
    n=bit=templates=0
    for d in range(23,D+1):
        for u in range(1,d):
            for v in range(u,d-u):
                if gcd(gcd(u,v),d)!=1:continue
                G=total(d,u,v);expected=low(d,u,v)
                assert (G if G<=d else None)==expected,(d,u,v,G,expected)
                n+=1
                if d<=60:
                    assert bit_genus(d,u,v)==G,(d,u,v,G,bit_genus(d,u,v))
                    bit+=1
                if d>max(v*(u-1),u*(v-1)):
                    s,c=affine(d,u,v)
                    assert G==s*d-c,(d,u,v,G,s,c)
                    templates+=1
    print('normalized reflection representatives classified:',n)
    print('independent h=d-2 bitset crosschecks:',bit)
    print('affine residue template identities:',templates)
    cs=list(coefficients(1))
    assert all((u,v) in {(1,1),(1,2),(1,3),(1,4),(2,2)} for u,v,*_ in cs)
    print('slope<=1 templates:',len(cs))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');p.add_argument('--max-d',type=int,default=110);p.add_argument('--templates',type=int);a=p.parse_args()
    if a.test:test(a.max_d)
    if a.templates is not None:
        for t in coefficients(a.templates):print(*t)
