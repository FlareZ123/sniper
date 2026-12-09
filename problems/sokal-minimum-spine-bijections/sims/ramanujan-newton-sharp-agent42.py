#!/usr/bin/env python3
"""Exact diagnostic for the sharp a-independent Newton-basis obstruction.
The all-size necessity is analytic; these tests check the local identities.
"""
from fractions import Fraction as F
from math import comb
from random import Random

def mulroot(p,b):
    q=[F(0)]*(len(p)+1)
    for i,v in enumerate(p): q[i]+=b*v; q[i+1]+=v
    return q

def val(p,t):
    s=F(0)
    for v in reversed(p): s=s*t+v
    return s

def deriv(p): return [i*p[i] for i in range(1,len(p))]
def G(p,c): return [(i+c)*p[i] for i in range(1,len(p))]
def shift(p,z):
    return [sum((p[k]*comb(k,i)*z**(k-i) for k in range(i,len(p))),F(0)) for i in range(len(p))]
def coords(p,ps):
    q=p+[F(0)]*(len(ps)-len(p)); out=[F(0)]*len(ps)
    for i in range(len(ps)-1,-1,-1):
        out[i]=q[i]
        for j,v in enumerate(ps[i]): q[j]-=out[i]*v
    assert not any(q)
    return out

def check(b,z,c):
    ps=[[F(1)]]
    for t in b: ps.append(mulroot(ps[-1],t))
    K0=[coords(shift(p,z),ps) for p in ps]
    K1=[coords(shift(G(p,c),z),ps) for p in ps]
    N=len(b); x=b[0]; count=0
    for i in range(1,N+1):
        assert K0[i][i-1]==i*z; count+=1
        if i>=2:
            assert K0[i][i-2]==z*((i-1)*b[i-1]-sum(b[:i-1]))+comb(i,2)*z*z; count+=1
    for i in range(1,N):
        p=ps[i]; C=p[0]; g=G(p,c); y0=z-b[0]; y1=z-b[1]
        A=val(p,y0); B=val(p,y1); U=val(g,y0); V=val(g,y1)
        for y in [y0,y1,F(7,3)]:
            assert val(G(ps[i+1],c),y)==(y+b[i])*val(g,y)+val(p,y)+c*C; count+=1
        d0=K0[i][0]*K0[i+1][1]-K0[i][1]*K0[i+1][0]
        d1=(K1[i][0]*K0[i+1][1]+K0[i][0]*K1[i+1][1]
            -K1[i][1]*K0[i+1][0]-K0[i][1]*K1[i+1][0])
        d2=K1[i][0]*K1[i+1][1]-K1[i][1]*K1[i+1][0]
        if y0!=y1:
            s=y1-y0
            assert d0==A*B
            assert d1==U*B+A*V+c*C*(A-B)/s
            assert d2==U*V+(U*(B+c*C)-V*(A+c*C))/s
        else:
            Ap=val(deriv(p),y0); Up=val(deriv(g),y0)
            assert d0==A*A
            assert d1==2*A*U-c*C*Ap
            assert d2==U*U+U*Ap-Up*(A+c*C)
        count+=3
    return count

if __name__=='__main__':
    rng=Random(42); count=0; cases=0
    for _ in range(350):
        n=rng.randrange(3,10); z=F(rng.randrange(0,8),rng.randrange(1,5)); c=F(rng.randrange(1,8),rng.randrange(1,5))
        x=F(rng.randrange(0,20),rng.randrange(1,5)); b=[x]+[F(rng.randrange(0,25),rng.randrange(1,5)) for _ in range(n-1)]
        if _%3==0: b[1]=x
        if _%7==0 and x>=z: b[1]=x-z
        count+=check(b,z,c);cases+=1
    for x,z in [(F(2),F(1)),(F(0),F(0)),(F(5,2),F(1)),(F(11,5),F(1)),(F(3),F(0))]:
        for c in [F(1,3),F(1),F(3)]:
            for b in [[x]*9,[x]+[max(x-z,0)]*8,[x]+[max(x-i*z,0) for i in range(1,9)]]:
                count+=check(b,z,c);cases+=1
    print('exact identity cases',cases,'identities',count,'PASS')
