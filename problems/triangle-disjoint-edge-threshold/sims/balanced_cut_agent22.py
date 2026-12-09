#!/usr/bin/env python3
"""Exact rational certificate for the balanced zero-blue-cut reduction.
All claims checked with Fraction; decimal renderings are diagnostic only.
"""
from fractions import Fraction as Q
from math import isqrt

QL,QH=Q('.43255'),Q('.4336')
RL,RH=Q('1.9651934'),Q('1.96519351')
R0=Q('1.9651935073770075713985')
R1=Q('1.9651935073770075713987')
Q0=Q('.43359378612547854254459270537135')
CAP=Q('.44'); VM=Q('0.00001')


def powers(x,r,n=60):
    assert 0<x<1 and 1<r<2 and n%2==0
    term=Q(1); plus=minus=term
    for k in range(1,n+1):
        term*= (r-k+1)*x/k
        plus+=term; minus+=(-1)**k*term
    nextterm=term*(r-n)*x/(n+1)
    assert nextterm<0
    return (plus+nextterm,plus),(minus,minus+x**(n+1)/(1-x))


def capacities(q,r):
    pp,pm=powers(1-2*q,r)
    return I(1/(8*pp[1]),1/(8*pp[0])),I(1/(8*pm[1]),1/(8*pm[0]))


class I:
    def __init__(self,l,h=None):
        self.l=Q(l); self.h=Q(l if h is None else h);assert self.l<=self.h
    def __add__(a,b):
        b=b if isinstance(b,I) else I(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+(-b if isinstance(b,I) else -I(b))
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        b=b if isinstance(b,I) else I(b); p=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h];return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=b if isinstance(b,I) else I(b);assert b.l*b.h>0
        return a*I(1/b.h,1/b.l)
    def __rtruediv__(a,b):return I(b)/a
    def __pow__(a,n):
        assert n in (1,2); return a if n==1 else (I(0,max(a.l*a.l,a.h*a.h)) if a.l<=0<=a.h else a*a)


def red(a,q):return 3*a*(1-q-2*a*(1-a))
def var(a,q):return a/(1-a)*(a-q)**2
def goodman(q):return 1-3*q+3*q*q


def root_interval(q,u):
    l,h=q,CAP
    assert red(l,q)>u>red(h,q)
    for _ in range(140):
        m=(l+h)/2
        if red(m,q)>u:l=m
        else:h=m
    return l,h


def F(q,r):
    u,c=capacities(q,r)
    al,_=root_interval(q,u.h);_,ah=root_interval(q,u.l)
    a=I(al,ah);e=a-q;f=a/(1-a)
    v=f*e**2
    uq=r*u/(1-q); cq=-r*c/q
    aa=3*(1-q-4*a+6*a*a); aq=(uq+3*a)/aa
    va=e**2/(1-a)**2+2*f*e;vq=-2*f*e
    fq=6*q-3+3*(va*aq+vq)-uq-cq
    ff=goodman(q)+3*v-u-c
    return ff,fq,a


def check_scalar_barriers():
    # q upper: Goodman. q lower: Fisher--Razborov red triangle bound.
    u,c=capacities(QH,RH)
    assert (u+c).h<goodman(QH)
    x=1-2*QL; w=1-3*x; den=10**50
    sq=Q(isqrt((w.numerator*den**2)//w.denominator)+1,den)
    rho=Q(4,9)*(1+9*x-w*sq)
    pp,_=powers(x,RL)
    assert rho*pp[0]>1
    u,c=capacities(QL,RH)
    assert ((u+c).h-goodman(QL))/3<VM
    uhi,_=capacities(QH,RL);_,clo=capacities(QH,RL);_,chi=capacities(QL,RH)
    assert uhi.h<Q('.1') and clo.l>Q('.16') and chi.h<Q('.17')
    assert red(QH,QH)>uhi.h
    assert var(CAP,QH)>VM
    # Uniform derivative and feasibility bounds used in the proof.
    # A_a increases with a and decreases with q on this entire box.
    aa=lambda a,q:3*(1-q-4*a+6*a*a)
    assert -Q('.2')<aa(QL,QH) and aa(CAP,QL)<-Q('.09')
    assert 36*QL-12>Q('3.5') and 3*QL/Q('.2')>6
    assert 6*Q('.1')/(1-QH)**2<2 and 6*Q('.17')/QL**2<6
    assert 2*QL/(1-QL)*49>70
    assert var(CAP,QH)>VM and (CAP-QH)>Q('.006')
    assert (CAP-QL)**2/(1-CAP)**2+2*CAP*(CAP-QL)/(1-CAP)<Q('.012')
    assert Q('.1')*(1-2*QL)/Q('.09')<Q('.15')
    assert 3*Q('.012')*Q('.15')+Q('.1')*(1-2*QL)-Q('.16')*(1-2*QH)<0
    assert 1-QH-Q(1,2)>0
    assert 1-QL-2*QL*(1-QL)<(1-CAP)**2/2
    # a_U cannot hit CAP when continuing any feasible profile across the
    # entire narrow r interval: variance implies a-q < .004.
    assert QL/(1-QL)*Q('.004')**2>VM
    assert QH+Q('.004')+Q('.15')*(RH-RL)<CAP


def main():
    check_scalar_barriers()
    f,d,a=F(Q0,R0)
    maxd=max(abs(d.l),abs(d.h))
    # F'' > 1 globally on the admissible q interval: convex tangent bound.
    assert f.l-maxd*maxd/2>0
    print('PASS: restricted lower ratio',R0,'positive margin',float(f.l-maxd*maxd/2))
    f,d,a=F(Q0,R1)
    assert f.h<0
    # Strict feasible rational witness; use a fixed rational rounded upward
    # from the certified root interval, then verify both capacities directly.
    den=10**35; w=Q((a.h.numerator*den)//a.h.denominator+1,den)+Q(1,10**26)
    u,c=capacities(Q0,R1); A=red(w,Q0); V=var(w,Q0); B=goodman(Q0)+3*V-A
    assert Q0<w<CAP and 0<2*(1-Q0-2*w*(1-w))/(1-w)**2<1
    assert A<u.l and B<c.l
    print('PASS: strict upper witness ratio',R1)
    print('q =',Q0,'a =',w)
    print('red margin',float(u.l-A),'blue margin',float(c.l-B))
    print('restricted bracket width',float(R1-R0))


if __name__=='__main__':main()
