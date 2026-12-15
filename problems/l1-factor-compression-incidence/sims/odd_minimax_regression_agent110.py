#!/usr/bin/env python3
"""Exact rational interval regression for the odd minimax proof.
Finite parameter checks are supplementary, not the proof of the all-width theorem.
"""
from fractions import Fraction as F
from math import isqrt
import hashlib
from pathlib import Path

SCALE=10**65

class I:
    def __init__(self,l,h=None):
        self.l=F(l)
        self.h=F(l if h is None else h)
        assert self.l<=self.h
    def __add__(a,b):
        b=iv(b); return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a): return I(-a.h,-a.l)
    def __sub__(a,b): return a+-iv(b)
    def __rsub__(a,b): return iv(b)+-a
    def __mul__(a,b):
        b=iv(b)
        x=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(x),max(x))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b)
        assert b.l*b.h>0
        return a*I(1/b.h,1/b.l)
    def __rtruediv__(a,b): return iv(b)/a
    def sqrt(a):
        assert a.l>=0
        def lower(x):
            return F(isqrt((x.numerator*SCALE*SCALE)//x.denominator),SCALE)
        return I(lower(a.l),lower(a.h)+F(1,SCALE))
    def pos(a): return a.l>0
    def contains(a,x): return a.l<=x<=a.h
    def __repr__(a): return f"[{float(a.l):.14g},{float(a.h):.14g}]"

def iv(x): return x if isinstance(x,I) else I(x)
def sq(x): return x*x
def rt(x): return iv(x).sqrt()

def isolate(m):
    n=m+1
    def H(x): return rt(2)*((m-1)*x-m)+(rt(n)-rt(m))*rt(m*x*x+n)
    lo,hi=F(1),F(n,m)
    assert H(lo).h<0 and H(hi).pos()
    for _ in range(120):
        mid=(lo+hi)/2
        h=H(mid)
        if h.h<0: lo=mid
        elif h.pos(): hi=mid
        else: raise AssertionError("ambiguous root sign at requested precision")
    x=I(lo,hi)
    assert (x-rt(F(n,m))).pos() and (F(n,m)-x).pos()
    return x

def verify(m):
    n=m+1; r=m+n
    x=isolate(m)
    rho=m*sq(x)/n
    alpha=rt(2/(1+rho)); beta=rt(2*rho/(1+rho))
    d=2/alpha+alpha-3; e=3-2/beta-beta
    lam=(rt(2)*m+rt(m*(m*sq(x)+n)))/(m*x+n)
    alt=(rt(2)*(m-1)*x+rt(n*(m*sq(x)+n)))/(m*x+n)
    assert (lam-alt).contains(0)
    W=2*rt(2)*lam-3; g=1-W; c=W-d; a0=1-d; h=r*g-4
    for z in [alpha,1-alpha,beta-1,rt(2)-beta,d,e,W,g,c,a0,4-m*g,4*W-h,
              alpha*sq(x)-beta,sq(x)-1-alpha*sq(x)+beta,
              lam-rt(2)*(1-F(1,r-1)),lam-1,F(4,3)-rho]:
        assert z.pos(), (m,z)
    A=a0+alpha*x; B=beta+g*x; C=beta+(1+e)*x
    D=A*B-C*c
    poly=beta*g+(a0*g+alpha*beta-c*(1+e))*x+alpha*g*sq(x)
    assert (D-poly).contains(0) and D.pos()
    P0=(B+c)/(A+C); U0=D/(A+C)
    assert (P0-m*x/(m*x+n)).contains(0)
    assert (U0-4*x/(m*x+n)).contains(0)
    M0=4*(beta+c+g*x)/D
    N0=4*x*(g+(alpha+W+e)*x)/D
    assert M0.contains(m) and N0.contains(n)
    ell=4*(W+e)-alpha*h; k=4*c-beta*h
    assert ell.pos() and (ell*sq(x)-k).pos()
    assert (ell*sq(x)-k-(4*(W*(sq(x)-1)+e*sq(x)+d)-h*(alpha*sq(x)-beta))).contains(0)
    assert (4*c+beta*(4-m*g)).pos()
    return lam

def check_rational_identities():
    # Polynomial coefficient and derivative identities on exact rational inputs.
    # These are finite regression checks of expressions, not universal proofs.
    for i in range(1,25):
        al=F(i,25); be=1+al/2; W=F(1,2)+al/4
        d=al/10; e=al/20; g=1-W; c=W-d; a0=1-d
        for t in (F(1,7),F(4,3),F(9,2)):
            A=a0+al*t; B=be+g*t; C=be+(1+e)*t
            D=A*B-C*c
            assert D==be*g+(a0*g+al*be-c*(1+e))*t+al*g*t*t
            P=F(2,5); DL=1+al*t; DR=be+t
            KL=c+d*P; KR=W+e*P
            UL=DL*P-KL; UR=DR*(1-P)-KR*t
            assert UL==A*P-c and UR==B-C*P
            assert (4*UL+4*KL)/DL==4*P
            assert (4*t*UR+4*KR*t*t)/DR==4*t*(1-P)
            for r in (5,7,9,21):
                h=r*g-4
                l=4*(W+e)-al*h; k=4*c-be*h
                assert l*t*t-k==4*(W*(t*t-1)+e*t*t+d)-h*(al*t*t-be)
    # Exact small-width rational comparisons used in the proof.
    assert F(6)>F(22,9)**2
    assert F(2)>F(519,368)**2
    assert F(6)>F(287,118)**2
    assert F(354)>F(166,9)**2
    assert F(6,7)>F(12,13)**2

if __name__=="__main__":
    proof=Path(__file__).resolve().parent.parent/"im-results/exact-odd-nonnegative-minimax-agent110.md"
    if proof.exists():
        data=proof.read_bytes()
        digest=hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()
        assert digest=="adf96eaf9cef326c4d228de2944f24ca14aff84e",digest
    check_rational_identities()
    ms=list(range(2,151))+[200,500,1000,10000]
    for m in ms:
        lam=verify(m)
        if m in (2,3,4,5,10000):
            print(f"m={m}, lambda^2={sq(lam)}")
    print(f"PASS: exact rational interval regressions for {len(ms)} widths and algebraic identity checks")
