#!/usr/bin/env python3
"""Exact sufficient Rouche certificate for Kromatic initial faces.
Inputs are a multiset of biclique blocks, isolate count t and clique s.
A positive result uses only integer/rational arithmetic; no float tolerance.
The search over rational centers/radii is optional and incomplete.
"""
from fractions import Fraction as F
from math import comb


def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r


def qpoly(blocks,t,s):
    p=[0]*t+[1]
    for a,b in blocks:
        q=[-1]+[0]*max(a,b)
        q[a]+=1;q[b]+=1
        p=mul(p,q)
    p+= [0]*max(0,s+1-len(p))
    p[0]-=1;p[s]+=1
    return p


def evalp(p,x):
    out=F(0)
    for a in reversed(p):out=out*x+a
    return out


def taylor(p,c):
    return [sum((F(p[j])*comb(j,i)*c**(j-i) for j in range(i,len(p))),F(0)) for i in range(len(p))]


def certificate(blocks,t,s,c,r,scale=1):
    """c is center in x=1+u; r is disk radius. Densest group mass counted exactly."""
    c,r=F(c),F(r)
    assert isinstance(scale,int) and scale>=1
    if not (0<c-r<c+r<1): return None
    h=max(F(a*b,a+b) for a,b in blocks)
    n=sum(F(a*b,a+b)==h for a,b in blocks)
    B=2**n
    z=taylor(qpoly(blocks,t,s),c)
    linear=abs(z[1])*r
    tail=abs(z[0])+sum((abs(z[i])*r**i for i in range(2,len(z))),F(0))
    rhs=(1+B)*(1-c+r)**(scale*s)
    return {"linear":linear,"tail":tail,"rhs":rhs,"gap":linear-tail-rhs,"B":B,"valid":linear>tail+rhs}


def search(blocks,t,s):
    p=qpoly(blocks,t,s)
    # The largest real root in (0,1) of each factor bounds the Q root below.
    # Bisection only needs the bracket with Q<0 and all block factors positive.
    lo,hi=F(0),F(1)
    for _ in range(50):
        m=(lo+hi)/2
        positive=all(m**a+m**b>1 for a,b in blocks)
        if positive and evalp(p,m)>0:hi=m
        else:lo=m
    c=(lo+hi)/2
    for k in range(2,20):
        r=(1-c)/2**k
        cert=certificate(blocks,t,s,c,r)
        if cert and cert['valid']:return c,r,cert
    return None

if __name__=='__main__':
    blocks=[(4,3),(12,2)]
    t,s=2,3
    c,r=F(15,16),F(1,64)
    cert=certificate(blocks,t,s,c,r)
    assert cert['valid'] and cert['gap']>F(1,10)
    from math import gcd
    K=sum(a+b for a,b in blocks)
    M=sum(a*b for a,b in blocks)
    A=t+sum(a for a,b in blocks)
    d=gcd(*(a+b for a,b in blocks))
    E=K//d
    assert gcd(E,s,A-s)==3
    assert gcd(K+s,M+s*K,s*M,A)==3
    # The same fixed base disk certifies every integral homothety m>=1,
    # by monotonicity of the right-hand side in m.
    for m in (1,2,3,10,100):
        assert certificate(blocks,t,s,c,r,m)['valid']
    print('Exact certificate: gap > 1/10; both older absolute gcd tests fail.')
    print('All integral homotheties certified by monotonicity.')
