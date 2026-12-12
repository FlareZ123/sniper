#!/usr/bin/env python3
"""Exact multiplicity-allocation obstruction for a Kromatic initial face."""
from collections import defaultdict
from fractions import Fraction
from math import gcd


def divisors(n):
    ds=[]
    k=1
    while k*k<=n:
        if n%k==0:
            ds.append(k)
            if k*k!=n:
                ds.append(n//k)
        k+=1
    return sorted(ds)


def phi(n):
    return sum(gcd(k,n)==1 for k in range(1,n+1))


def test(blocks,t,s,mode='absolute',field_degree=1):
    """mode = absolute, real, or field; field uses a simple zero of degree field_degree."""
    h=max(Fraction(a*b,a+b) for a,b in blocks)
    orders=defaultdict(int)
    for a,b in blocks:
        if Fraction(a*b,a+b)==h:
            orders[a+b]+=1
    d=gcd(*orders)
    r=gcd(*orders.values())
    es={K//d:n//r for K,n in orders.items()}
    D=sum(e*n for e,n in es.items())
    A=t+sum(max(a,b) for a,b in blocks)
    m0=s//gcd(r,s)
    m1=(A-s)//gcd(r,A-s) if A>s else 0
    g=gcd(D,m0,m1)
    counts=defaultdict(int)
    for e,n in es.items():
        for q in divisors(2*e):
            if e%q:
                counts[q]+=n
    assert sum(phi(q)*m for q,m in counts.items())==D
    degrees={0}
    for q,m in counts.items():
        f=phi(q)
        step=1 if mode=='absolute' else (2 if mode=='real' and q>2 else 1)
        if mode=='field':
            step=f//gcd(f,field_degree)
        degrees={k+i*m for k in degrees for i in range(0,f+1,step)}
    surviving=sorted(k for k in degrees if 0<k<D and k*g%D==0)
    return {'D':D,'g':g,'es':es,'counts':dict(counts),'surviving':surviving}


if __name__=='__main__':
    B=[(4,3)]+[(12,2)]*4
    a=test(B,2,3)
    assert (a['D'],a['g'],a['surviving'])==(9,3,[])
    print('Absolute certificate:',a)
    B=[(10,9)]*4+[(90,5)]
    a=test(B,2,3)
    b=test(B,2,3,'real')
    c=test(B,2,3,'field',1)  # t>0, s odd: simple rational zero u=-1
    assert (a['D'],a['g'],a['surviving'])==(9,3,[3,6])
    assert b['surviving']==c['surviving']==[]
    print('Rational (but not absolute degree-test) certificate:',b)
