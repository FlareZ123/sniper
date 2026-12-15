#!/usr/bin/env python3
"""Independent MPFR covering proof of A92's two strict coefficient tests.
All interval endpoints directed; all splits and acceptance exact.
Run alongside positivity81.py (same MPFR backend).
"""
from positivity81 import I, ZERO, ONE, TWO, Fraction


def box(l,r): return I(I(l).l,I(r).h)

def horner(coeff,x):
    p=I(0)
    for c in reversed(coeff): p=p*x+c
    return p


def powi(x,n):
    p=I(1)
    for _ in range(n): p=p*x
    return p


def upper_tail(t): return I(ZERO,t.h)


def cell(l,r):
    a=box(l,r); delta=a-1
    target=delta*(1-delta)*(1+delta).rgamma()
    b=[I(0)]
    for k in range(1,19):
        x=(k+1)*a-2
        # Recurrence handles 0<x<1, with gamma monotone on [2,infty).
        b.append(x*(x+1)/(x+2).monotone('gamma') if x.l<TWO else I(1)/x.monotone('gamma'))
    def H(t):
        p=I(t)
        return p*horner(b[1:15],p)+upper_tail(b[15]*powi(p,15)/(1-p))
    half=Fraction(1,2)
    if H(half).l<=target.h: return None
    # Separate lower and upper scalar searches, never discard an uncertain root.
    low,high=Fraction(0),half
    for _ in range(18):
        mid=(low+high)/2
        if H(mid).h<target.l: low=mid
        else: high=mid
    Rlo=low
    low,high=Fraction(0),half
    for _ in range(18):
        mid=(low+high)/2
        if H(mid).l>target.h: high=mid
        else: low=mid
    R=box(Rlo,high)
    c=[]
    for m in range(7):
        c.append(horner(b[m+1:m+12],R)+upper_tail(b[m+12]*powi(R,11)/(1-R)))
    if c[0].l<=ZERO or c[1].l<=ZERO or c[2].l<=ZERO:return None
    v=4*c[0]*c[3]/(c[1]*c[2]); r=2*c[0]/c[1]
    p=-1+r*r/c[0]*horner([c[2],-c[3],c[4],-c[5],c[6]],r)
    if v.h<ONE and p.h<ZERO: return v.h,p.h
    return None


def main():
    todo=[(Fraction(101,100),Fraction(2),0)]; n=splits=depth=0; vmax=pmax=None
    while todo:
        l,r,d=todo.pop(); out=cell(l,r)
        if out is None:
            assert d<22,(l,r,d)
            m=(l+r)/2; todo.extend(((l,m,d+1),(m,r,d+1)));splits+=1
        else:
            n+=1;depth=max(depth,d);v,p=out
            vmax=v if vmax is None else max(vmax,v);pmax=p if pmax is None else max(pmax,p)
    assert n==splits+1
    print('PASS',n,'leaves',splits,'splits, depth',depth,'strict upper bounds',vmax.approx(2),pmax.approx(2),flush=True)
if __name__=='__main__':main()
