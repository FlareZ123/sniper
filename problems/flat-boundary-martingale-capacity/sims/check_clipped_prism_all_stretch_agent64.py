"""Exact rational interval certificate for the all-stretch clipped-prism theorem.
No floating-point operations or sampled-parameter assumption. Every target
point is in a certified closed box or in one of its exact dyadic children.
"""
from fractions import Fraction as F
from math import isqrt
from collections import Counter

class I:
    def __init__(self,l,h=None):
        self.l=F(l); self.h=F(l if h is None else h)
        assert self.l<=self.h
    def __add__(x,y):
        y=y if isinstance(y,I) else I(y)
        return I(x.l+y.l,x.h+y.h)
    __radd__=__add__
    def __neg__(x): return I(-x.h,-x.l)
    def __sub__(x,y): return x+-y
    def __rsub__(x,y): return -x+y
    def __mul__(x,y):
        y=y if isinstance(y,I) else I(y)
        t=[x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h]
        return I(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=y if isinstance(y,I) else I(y)
        assert y.l*y.h>0
        return x*I(1/y.h,1/y.l)
    def __pow__(x,n):
        assert n>=0 and x.l>=0
        return I(x.l**n,x.h**n)
    def sqrt(x):
        assert x.l>=0
        B=1<<20
        # floor(sqrt(floor(B^2*x))) = floor(B*sqrt(x)).
        lo=x.l*B*B; hi=x.h*B*B
        return I(F(isqrt(lo.numerator//lo.denominator),B),
                 F(isqrt(hi.numerator//hi.denominator)+1,B))

def check(a,L,t):
    # Exclude only boxes disjoint from a^2 <= 2L^2.
    if a.l*a.l>2*L.h*L.h: return 1
    b=a*t
    D=4*(2-(2+(a/L)**2).sqrt())
    # D>=0 on the target region.
    D=I(max(D.l,F(0)),max(D.h,F(0)))
    U=4-F(2,3)*a**2
    A=4-2*a**2
    R=L*(8-D*a/2)+A
    C=U*L/R
    E1=C*(6*(-b**3+2*b**2+6*b+4)-3*D*(1+b))-2*b*(1+b)*(6-b**2)
    E2=C*(3*D*(1-b)+6*(b**3+2*b**2-6*b+4))+2*b*(1-b)*(6-b**2)
    E3=12+b**4-C*(24+12*b**2-3*D*b)
    if min(E1.l,E2.l,E3.l)>0: return 2
    return 0

def run():
    st=[(I(0,1),I(F(1,2),F(3,2)),I(0,1),0)]
    n=Counter(); maxd=0
    while st:
        a,L,t,depth=st.pop()
        r=check(a,L,t)
        if r:
            n[r]+=1; maxd=max(maxd,depth); continue
        n[0]+=1
        if depth>=45:
            raise AssertionError((a.l,a.h,L.l,L.h,t.l,t.h))
        v=[a,L,t]; j=depth%3
        m=(v[j].l+v[j].h)/2
        v1=v.copy(); v2=v.copy()
        v1[j]=I(v[j].l,m); v2[j]=I(m,v[j].h)
        st.extend([(*v1,depth+1),(*v2,depth+1)])
    assert n[1]+n[2]==n[0]+1
    print("PASS", "certified", n[2], "excluded", n[1],
          "bisections", n[0], "max_depth", maxd)
    assert (n[2],n[1],n[0],maxd)==(10583,296,10878,25)

if __name__=="__main__": run()
