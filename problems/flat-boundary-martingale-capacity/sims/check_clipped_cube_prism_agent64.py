"""Exact rational interval certificate for the middle-stretch clipped-cube prisms.

The whole compact (a,L,t) box is covered, not a sample.  All interval
operations are rational; square roots have certified dyadic enclosures.
"""
from fractions import Fraction as F
from math import isqrt
from collections import Counter
class I:
    def __init__(self,l,h=None): self.l=F(l); self.h=F(l if h is None else h); assert self.l<=self.h
    def __add__(x,y):
        y=y if isinstance(y,I) else I(y)
        return I(x.l+y.l,x.h+y.h)
    __radd__=__add__
    def __neg__(x):return I(-x.h,-x.l)
    def __sub__(x,y):return x+-y
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        y=y if isinstance(y,I) else I(y); t=[x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h];return I(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=y if isinstance(y,I) else I(y);assert y.l*y.h>0;return x*I(1/y.h,1/y.l)
    def __pow__(x,n):
        assert n>=0 and x.l>=0;return I(x.l**n,x.h**n)
    def sqrt(x):
        assert x.l>=0; B=1<<20
        return I(F(isqrt((x.l*B*B).numerator//(x.l*B*B).denominator),B),F(isqrt((x.h*B*B).numerator//(x.h*B*B).denominator)+1,B))

def check(a,L,t):
    b=a*t
    S=(3+(a/L)**2).sqrt()
    D=(3-S)/2
    A=1-a**3/6
    U=1-a**3/24
    R=A+L*(3-a**2/2)+a**2*(3*L**2+a**2).sqrt()/6
    C=U*L/R
    Qnum=C*(3-D*b**2+b**3)+b**6/48-b**3/2
    Pnum=1+C*(D*b**2-b**3-3)+b**6/144+b**3/6
    Rnum=C*(S+3*b-b**3/2)+b**4/24-b
    return min(Qnum.l,Pnum.l,Rnum.l)>0

def run():
    st=[(I(0,1),I(F(1,4),F(3,2)),I(0,1),0)]; n=Counter(); maxd=0
    while st:
        a,L,t,depth=st.pop(); r=check(a,L,t)
        if r: n[1]+=1;maxd=max(maxd,depth);continue
        n[0]+=1
        if depth>=45:raise AssertionError((a.l,a.h,L.l,L.h,t.l,t.h))
        v=[a,L,t]; j=depth%3; m=(v[j].l+v[j].h)/2; v1=v.copy(); v2=v.copy(); v1[j]=I(v[j].l,m); v2[j]=I(m,v[j].h);st.extend([(*v1,depth+1),(*v2,depth+1)])
    print(n,maxd)
if __name__=='__main__':run()
