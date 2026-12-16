#!/usr/bin/env python3
"""Exact rational box certificate for the cone-compatible peak inequality."""
from fractions import Fraction as F

def U(p,q): return (1-p*q)/(p+q)
def c(x): return (1-x*x)/(1+x*x)
def s(x): return 2*x/(1+x*x)
def E(k,z): return k*k*(1+z*z)*(2*k+1-z*z*k*k)/(1+z*z*k*k)**2

def check(a,b,d,e):
    # p in [a,b], q in [d,e]. A34 gives p+q<1/sqrt(3)<3/5;
    # K<3/2 and U^2<=E(K,q)<=9 give p+q>3/10.
    if a+d>F(3,5) or b+e<F(3,10): return 1
    lo=U(b,e)
    hi=min(F(3),U(a,d)) if a+d else F(3)
    if lo>3 or hi*hi<=F(5,2): return 2
    if (1+hi*hi)*(1+b*b)<=4 or (1+hi*hi)*(1+e*e)<=4: return 3
    # E increases in k when k*z<1 and decreases in z there. Use
    # K=U/(U-p)<3/2 and the corresponding symmetric bound.
    K=min(F(3,2),lo/(lo-b)) if lo>b else F(3,2)
    J=min(F(3,2),lo/(lo-e)) if lo>e else F(3,2)
    if lo*lo>E(K,d) or lo*lo>E(J,a): return 4
    # 2A+B-1 = p*[U-q*(1+2cos(2atan p)+cos(2atan q))].
    # R,S are upper bounds for the tangents of the half-cone angles.
    v=lo-e*(1+2*c(a)+c(d))
    den1=lo-b*c(d); den2=lo-e*c(a)
    if v>0 and den1>0 and den2>0:
        R=b*s(e)/den1; S=e*s(b)/den2
        if R*S<1 and a*v > ((R+S)/(1-R*S))**2/4: return 5
    return 0

def run():
    stack=[(F(0),F(3,5),F(0),F(3,5),0)]
    counts=[0]*6; deepest=0
    while stack:
        a,b,d,e,depth=stack.pop(); deepest=max(deepest,depth)
        z=check(a,b,d,e)
        if z:
            counts[z]+=1;continue
        counts[0]+=1
        if depth>=50: raise AssertionError(('unclosed box',a,b,d,e))
        if b-a>=e-d:
            m=(a+b)/2; stack.extend([(a,m,d,e,depth+1),(m,b,d,e,depth+1)])
        else:
            m=(d+e)/2; stack.extend([(a,b,d,m,depth+1),(a,b,m,e,depth+1)])
    print('Exact box certificate: internal, sum, U, high-high, cone-tie, weighted:',counts,'max depth',deepest)
    assert sum(counts[1:])==counts[0]+1
if __name__=='__main__': run()
