#!/usr/bin/env python3
"""Independent exact residual for the Bernoulli-gap normalized LC proof.
No approximation or reliance on the previous certificate's residual list.
"""
from math import comb
from fractions import Fraction as Q
from collections import Counter

def F(t,k):
    return Q(3*t*comb(t+k-1,t),4*(3*(k+t)*(k+1)+t*t))

def G(t,c):
    a=t*(c-1)//2;b=t*c//2
    return Q(3*t*comb(a+t,t),4*(3*(b+t)*(b+1)+t*t))

def low(t,c,k):
    d=c+1; E=t*c; N=t*d; v=k*(k+t+1); w=k*(E-k)
    if (N+1)*pow(k+1,d)>pow(k+1+t,d):
        return False
    q=pow(k+t,d); p=(N+1)*pow(k,d)
    return (q-p)**2*(v+d*t)*w >= q*q*v*(w+E+1)

def central(t,c,k):
    E=t*c; a=(E-t)//2
    lam=Q(t,(k+t)*(k+1)); mu=Q(t,E*(E-t+1))
    gap=1/(1/(lam+mu*(1-lam))+Q(t,3))
    em,e,ep=[Q(c,comb(t+min(j,E-j,a),t)) for j in (k-1,k,k+1)]
    return e<1 and (1-e)**2 >= (1+em)*(1+ep)*(1-gap)

def exact(t,c,k):
    d=c+1; E=t*c; N=t*d
    p=[comb(comb(j+t,t),d) for j in range(k+2)]
    h=[sum((-1)**i*comb(N+1,i)*p[j-i] for i in range(j+1)) for j in (k-1,k,k+1)]
    x,y,z=h
    assert x>0 and y>0 and z>0,(t,c,k,'support')
    assert y*y*k*(E-k)>x*z*(k+1)*(E-k+1),(t,c,k,'normalized strict margin')

def run():
    assert 102900*3**12<8**12
    assert Q(99,100)**2*(1+Q(4,99))>1
    rows=[(2,2,3),(3,10,4),(11,36,5),(37,106,6),(107,255,7)]
    for lo,hi,K in rows:
        assert F(12,K)>=hi
        assert K-1<=6*(lo-1)
        for k in range(2,K):
            assert low(12,lo,k),(lo,k)
    for c in range(2,8):
        assert G(12,c)>=c
    total=0
    for t in (4,6,8,10):
        stats=Counter(); largest=0
        for c in range(2,256):
            E=t*c; a=(E-t)//2; b=E//2
            k=2
            while k<=min(a+1,b) and F(t,k)<c:
                if comb(k-1+t,t)<c+1: stats['boundary']+=1
                elif low(t,c,k): stats['low']+=1
                elif central(t,c,k): stats['central']+=1
                else:
                    exact(t,c,k); stats['exact']+=1; largest=max(largest,c)
                k+=1
            if G(t,c)<c:
                for k in range(a+2,b+1):
                    if comb(k-1+t,t)<c+1: stats['boundary']+=1
                    elif low(t,c,k): stats['low']+=1
                    elif central(t,c,k): stats['central']+=1
                    else:
                        exact(t,c,k); stats['exact']+=1; largest=max(largest,c)
        total+=stats['exact']
        print('t',t,'exact',stats['exact'],'largest c',largest,'other',dict(stats),flush=True)
    print('PASS',total,'exact residual inequalities; all strictly positive',flush=True)

if __name__=='__main__': run()
