#!/usr/bin/env python3
"""Independent separator construction for the uncorrected integer sextic."""
from fractions import Fraction as Q
from permutation9_cone_agent1 import C
from math import gcd,lcm
N=9;D=8

def evalvec(A,B,G,T,U,C=C):
    z=(30*A,12*B,6*G,2*T,2*U,0,0,0,0,0,0)
    h=(0,2*D*A,0,4*(D+2)*B,Q(12*D,N)*B,(2*D+12)*G,Q(20*D,N)*G,6*(D+4)*T,(2*D+16)*U+Q(12*D,N)*T,18*(U-Q(T,N)),Q(30*D,N)*U)
    return tuple(sum(c*v for c,v in zip(C,vec)) for vec in (z,h))

def at(z,y,C=C):
    assert len(y)==9 and sum(y)==0
    t=sum(a*a for a in y);g=sum(a**3 for a in y);u=sum(a**4 for a in y)
    return evalvec(z**4,z*z*t,z*g,t*t,u,C)

def sphere(C=C):
    return evalvec(Q(3,99),Q(8,99),Q(0),Q(80,99),Q(192,891),C)

def strict(C=C):
    v=at(12,[7,7]+[-2]*7,C);s=sphere(C)
    x=(v[0]+s[0],v[1]+s[1]);a=at(1,[0]*9,C);b=at(0,[1,-1]+[0]*7,C)
    det=lambda v,w:v[0]*w[1]-v[1]*w[0]
    den=det(a,b);u=-det(x,b)/den;w=-det(a,x)/den
    assert u>0 and w>0 and den>0
    assert tuple(x[i]+u*a[i]+w*b[i] for i in range(2))==(0,0)
    return v,s,a,b,u,w
if __name__=='__main__':
    for x in strict():print(x)
