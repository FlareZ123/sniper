#!/usr/bin/env python3
"""Closed symmetric limiting root domain: strict open trap or strict parabolic-angle gate."""
from fractions import Fraction as Q
from dataclasses import dataclass
from collections import Counter

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __add__(a,b):
        b=iv(b); return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a): return I(-a.hi,-a.lo)
    def __sub__(a,b): return a+-iv(b)
    def __rsub__(a,b): return iv(b)+-a
    def __mul__(a,b):
        b=iv(b); p=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi]; return I(min(p),max(p))
    __rmul__=__mul__
    def sq(a):
        return I(0 if a.lo<=0<=a.hi else min(a.lo*a.lo,a.hi*a.hi), max(a.lo*a.lo,a.hi*a.hi))
    def cube(a): return I(a.lo**3,a.hi**3)
    def bisect(a):
        m=(a.lo+a.hi)/2; return I(a.lo,m),I(m,a.hi)

def iv(x): return x if isinstance(x,I) else I(Q(x),Q(x))

def classify(s,t):
    x=s.sq()-t.sq(); r=s.sq()+t.sq()
    if x.hi<0 or x.lo>Q(1,2) or r.hi<1: return 'outside'
    y=2*s*t; L=r.sq(); p=y.sq()-x.sq(); q=2*x*y
    # Limit wrap requires v=arg(1-a)>=gamma=arg(lambda).
    M=(1-x)*p+y*q; N=y*p-(1-x)*q
    if N.hi<0: return 'nowrap'
    d=(1-s).sq(); e=t.sq()
    P=p*(e-d)-2*q*(1-s)*t-(d+e).sq()
    J=2*p*(1-s)*t+q*(e-d)
    if P.lo>0:
        if (y*P-x*J).lo>0: return 'parabolic-angle'
        if (P.sq()-J.sq()).lo>=0 or (2*M*P*J-N*(J.sq()-P.sq())).lo>0:
            return 'parabolic-wrap'
    # Strict inequalities are essential: trapping must persist under parameter perturbation.
    m=y-x; n=y+x
    if p.hi<2 and m.lo>0 and (32*m.sq()-L.cube()).lo>0 and ((4*m+n*L).cube()-54*m*L.cube()).lo>0:
        return 'strict-trap'
    return None

def main():
    C=Counter(); maxdepth=0; stack=[(I(Q(1,2),Q(1)),I(Q(1,2),Q(1)),0)]
    while stack:
        s,t,d=stack.pop(); maxdepth=max(maxdepth,d)
        label=classify(s,t)
        if label:
            C[label]+=1; continue
        if d>=28: raise AssertionError(('unresolved',s,t,d))
        if s.hi-s.lo>=t.hi-t.lo:
            for z in s.bisect(): stack.append((z,t,d+1))
        else:
            for z in t.bisect(): stack.append((s,z,d+1))
    print(dict(C));print('leaves',sum(C.values()),'maximum depth',maxdepth)
if __name__=='__main__':main()
