#!/usr/bin/env python3
"""Exact scalar evaluator for the full limiting gap spectrum.

Usage: python3 cantor_gap_spectrum1.py [max_s] [tau ...]
For integer s>=1 and rational nonnegative tau. --test compares with the
independent finite-cylinder enumeration in check_cantor_rotation1.py.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb
import sys


@lru_cache(None)
def moment(n):
    if n==0:return Q(1)
    return Q(2,3*(3**n-1))*sum(comb(n,k)*moment(k) for k in range(n))


def polynomial(n,t):
    return sum((comb(n,k)*(-t)**(n-k)*moment(k) for k in range(n+1)),Q(0))


@lru_cache(None)
def positive(n,t):
    """E[(X-t)_+^n], X=sum Bernoulli(2/3)*3^-i, rational t."""
    def outside(v):
        if v<=0:return polynomial(n,v)
        if v>=Q(1,2):return Q(0)
        return None
    direct=outside(t)
    if direct is not None:return direct
    seen={};trail=[];v=t
    while True:
        if v in seen:
            # Exact cycle closure in affine equations P(v_i)=a_i P(v_next)+b_i.
            k=seen[v];a=Q(1);b=Q(0)
            for _,r,u in trail[k:]:
                b+=a*u;a*=r
            value=b/(1-a)
            for _,r,u in reversed(trail[:k]):value=r*value+u
            return value
        seen[v]=len(trail)
        a=Q(0);b=Q(0);nxt=None
        for digit,weight in [(0,1),(1,2)]:
            w=3*v-digit;r=Q(weight,3**(n+1));z=outside(w)
            if z is None:
                assert nxt is None
                nxt=w;a=r
            else:b+=r*z
        if nxt is None:
            value=b
            for _,r,u in reversed(trail):value=r*value+u
            return value
        trail.append((v,a,b));v=nxt


def zpositive(n,t):
    """E[(Z-t)_+^n], Z=3/4-X/2."""
    u=Q(3,2)-2*t
    if u<=0:return Q(0)
    return (sum((comb(n,k)*u**(n-k)*(-1)**k*moment(k) for k in range(n+1)),Q(0))
            -(-1)**n*positive(n,u))/2**n


def F(s,tau):
    assert s>=1 and tau>=0
    n=s+1;L=3**(n+1)
    if tau==0:
        a=Q(8,L-7)-Q(6,L-5);b=Q(4,3*(L-5))-Q(1,3*(L-2))
        return (a*moment(n)+b*zpositive(n,Q(0)))/n
    z=Q(0);j=0;u=3*tau/2
    while u<Q(3,4):
        a=8*7**j-6*5**j;b=Q(4*5**j-2**j,3)
        z+=(a*positive(n,u)+b*zpositive(n,u))/(L**(j+1))
        j+=1;u*=3
    return z/n


def test():
    from check_cantor_rotation1 import phase, moment as finite_moment
    m=6;hist=phase(m,1);count=0
    for s in range(1,5):
        for d in [5,7,9,11,13,16,19,25,27,32]:
            for p in [0,1,d//4,d//2,(d+1)//2]:
                t=Q(p,d);v=F(s,t);lo=finite_moment(hist,m,s,t)
                assert lo<=v<=lo+Q(2*s,3**m),(s,t,lo,v)
                count+=1
    assert F(1,Q(0))==Q(3,176)
    assert F(2,Q(0))==Q(1013,658008)
    assert F(3,Q(0))==Q(3233,16176384)
    assert F(1,Q(1,3))==Q(1,3888)
    for s in range(1,11):
        assert F(s,Q(1,2))==0
        assert F(s,Q(4,9))*3**(s+2)==F(s,Q(1,3))
    print(count,'exact independent finite-cylinder interval comparisons PASS')
    print('Exact constants and 10 endpoint scaling identities PASS')


if __name__=='__main__':
    if '--test' in sys.argv:test()
    else:
        max_s=int(sys.argv[1]) if len(sys.argv)>1 else 4
        taus=list(map(Q,sys.argv[2:])) if len(sys.argv)>2 else [Q(0),Q(1,12),Q(1,6),Q(1,4),Q(1,3),Q(5,12),Q(1,2)]
        for s in range(1,max_s+1):
            for tau in taus:print('s',s,'tau',tau,'F',F(s,tau),flush=True)
