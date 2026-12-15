#!/usr/bin/env python3
"""Rigorous fixed-alpha (7/5) beta-threshold certificate.
Only transcendental primitive: correctly rounded MPFR gamma, evaluated
on a rational argument enclosure using Gamma monotonicity on [3/2,infty).
All following signs, polynomial transformations, and dyadic subdivisions
use integers/Fraction; no binary floating point in any decision.
"""
from ctypes import (CDLL, Structure, POINTER, byref, c_long, c_ulong, c_int,
                    c_char_p, c_void_p, create_string_buffer)
from fractions import Fraction as Q
from math import comb, factorial, lcm
import json, sys

PREC, BITS, N = 1024, 512, 65
SCALE = 1 << BITS
A = Q(7,5)
BL = Q(16017306405684910777,10**19)
BU = Q(16017306405684910778,10**19)
X0 = Q(9535158595519167031,10**18)
XL = Q(953515859551916,10**14)
XU = Q(953515859551918,10**14)
RNDU, RNDD, RNDN = 2,3,0

class Mpfr(Structure):
    _fields_ = [('prec',c_long),('sign',c_int),('exp',c_long),('ptr',c_void_p)]
class Mpz(Structure):
    _fields_ = [('alloc',c_int),('size',c_int),('ptr',c_void_p)]
m = CDLL('libmpfr.so.6'); g = CDLL('libgmp.so.10')
P=POINTER(Mpfr); Z=POINTER(Mpz)
def proto(lib,name,args,ret=c_int):
    f=getattr(lib,name); f.argtypes=args;f.restype=ret;return f
init=proto(m,'mpfr_init2',[P,c_long],None)
clear=proto(m,'mpfr_clear',[P],None)
setstr=proto(m,'mpfr_set_str',[P,c_char_p,c_int,c_int])
div=proto(m,'mpfr_div',[P,P,P,c_int])
gamma=proto(m,'mpfr_gamma',[P,P,c_int])
uidiv=proto(m,'mpfr_ui_div',[P,c_ulong,P,c_int])
mul2=proto(m,'mpfr_mul_2ui',[P,P,c_ulong,c_int])
getz=proto(m,'mpfr_get_z',[Z,P,c_int])
zinit=proto(g,'__gmpz_init',[Z],None)
zclear=proto(g,'__gmpz_clear',[Z],None)
zstr=proto(g,'__gmpz_get_str',[c_void_p,c_int,Z],c_void_p)


def coef(k,beta,upper):
    """Integer outward bound for SCALE/Gamma(A*k+beta)."""
    q=A*k+beta
    assert q>=Q(3,2)
    t,u,v=Mpfr(),Mpfr(),Mpfr()
    for z in [t,u,v]:init(byref(z),PREC)
    z=Mpz();zinit(byref(z))
    try:
        assert setstr(byref(t),str(q.numerator).encode(),10,RNDN)==0
        assert setstr(byref(u),str(q.denominator).encode(),10,RNDN)==0
        # Gamma increasing: use lower gamma for upper reciprocal, conversely.
        gr=RNDD if upper else RNDU
        rr=RNDU if upper else RNDD
        div(byref(v),byref(t),byref(u),gr)
        gamma(byref(t),byref(v),gr)
        uidiv(byref(v),1,byref(t),rr)
        mul2(byref(v),byref(v),BITS,rr)
        getz(byref(z),byref(v),rr)
        buf=create_string_buffer(1024); zstr(buf,10,byref(z))
        return int(buf.value)
    finally:
        zclear(byref(z))
        for z in [t,u,v]:clear(byref(z))


def coeffs(lo,hi):
    # Gamma increasing, so reciprocal lower at hi, upper at lo.
    return [[coef(k,hi,False),coef(k,lo,True)] for k in range(N+1)]


def trunc_poly(C,der=0,upper=False):
    # Derivative truncation parity: signs (-1)^k for x>=0.
    # even k upper truncation, odd k lower truncation, for every derivative.
    end=N-1 if upper else N
    return [(-1)**k*(C[k][(k%2==0)==upper])*factorial(k)//factorial(k-der)
            for k in range(der,end+1)]


def val(p,x):
    y=Q(0)
    for c in reversed(p):y=y*x+c
    return y/SCALE


def bernstein(p,l,r):
    d=len(p)-1
    pshift=[(r-l)**k*sum(p[j]*comb(j,k)*l**(j-k) for j in range(k,d+1)) for k in range(d+1)]
    den=lcm(*(comb(d,k) for k in range(d+1)))
    return [sum(pshift[k]*comb(j,k)*(den//comb(d,k)) for k in range(j+1)) for j in range(d+1)]


def split(B):
    d=len(B)-1; row=B[:]; L=[0]*(d+1); R=[0]*(d+1)
    for i in range(d+1):
        L[i]=row[0]<<(d-i); R[d-i]=row[-1]<<(d-i)
        row=[x+y for x,y in zip(row,row[1:])]
    return L,R


def positive(p,l,r):
    root=bernstein(p,l,r)
    leaves=[]; todo=[('',root)]
    while todo:
        path,B=todo.pop()
        if min(B)>0:
            leaves.append(path);continue
        assert len(path)<80,('unresolved',l,r,path)
        L,R=split(B);todo.extend([(path+'1',R),(path+'0',L)])
    print('positive',l,r,'degree',len(p)-1,'leaves',len(leaves),'max depth',max(map(len,leaves)))
    return leaves


def elementary():
    # Finite scalar checks in tail proof, all exact rational.
    assert Q(2,3)**7 < Q(7,12)**5
    assert 8**7>18**5 and 8**7<20**5
    # sin(pi/5)>7/12 follows by squaring (10-2sqrt5)/16.
    assert Q(5) < Q( (Q(10)-16*Q(7,12)**2)/2 )**2
    assert Q(10)-16*Q(7,12)**2>0
    assert Q(5)>Q(2)**2 and Q(5)<Q(7,3)**2
    z=Q(44,49)
    assert 1-z*z/2+z**4/24-z**6/720>Q(3,5)
    assert sum(Q(24,5)**k/factorial(k) for k in range(9))>100
    C=Q(3325,28512)
    assert C==Q(19,36)*Q(7,22)*Q(25,36)
    assert 8**4<6**5
    assert (Q(10,7)*6+Q(1,2))/(100*C)<1
    assert Q(8,5)<BL<BU<Q(161,100)
    # Alternating tails through order two at x <=20: for k>=64,
    # Gamma ratio >=A*k+beta, derivative multiplier ratio <=(k+1)/(k-1).
    assert Q(20)*Q(65,63)<A*64+Q(8,5)


def main():
    elementary()
    cL,cU,cB=coeffs(BL,BL),coeffs(BU,BU),coeffs(BL,BU)
    neg=val(trunc_poly(cL,upper=True),X0)
    assert neg<0
    print('strict negative witness at BL, upper bound:',float(neg))
    tasks=[]
    for name,C,der,l,r in [('BU',cU,0,0,20),('left',cB,0,0,9),('right',cB,0,10,20),('convex',cB,2,9,10)]:
        p=trunc_poly(C,der=der)
        paths=positive(p,l,r)
        tasks.append(dict(name=name,der=der,l=l,r=r,poly=p,paths=paths))
    dl=val(trunc_poly(cB,der=1,upper=True),XL)
    du=val(trunc_poly(cB,der=1),XU)
    print('derivative signs (uniform beta interval):',float(dl),float(du))
    assert dl<0<du
    print('beta bracket',BL,BU,'x bracket',XL,XU)
    result={'scale':SCALE,'N':N,'BL':[BL.numerator,BL.denominator],'BU':[BU.numerator,BU.denominator], 'X0':[X0.numerator,X0.denominator], 'XL':[XL.numerator,XL.denominator], 'XU':[XU.numerator,XU.denominator], 'cL':cL,'cU':cU,'cB':cB,'tasks':tasks}
    if len(sys.argv)>1:
        with open(sys.argv[1],'w') as f:json.dump(result,f,separators=(',',':'))
    print('ALL EXACT SIGNS PASS')
if __name__=='__main__':main()
