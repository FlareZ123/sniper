#!/usr/bin/env python3
"""Directed MPFR endpoint enclosures; exact rational Bernstein positivity.
Proves E_{a,a}(-t**a)>0 for 1<=a<=8/5, 0<=t<=1/(-cos(pi/a)).
Analytic justifications: Gamma increasing for x>=2; recurrence at x in [1,2];
X(a)=cos(pi*(1-1/a))**(-a) increasing; odd alternating tail lower bound.
MPFR via ctypes, adapted from certify_phase111.py (agent111).
"""
import ctypes as C
import ctypes.util
from fractions import Fraction as Q
from math import comb
from contextlib import contextmanager

P = 192
UP,DOWN,RNDN=2,3,0
class Raw(C.Structure):
    _fields_=[('prec',C.c_long),('sign',C.c_int),('exp',C.c_long),('limbs',C.POINTER(C.c_ulong))]
R=C.POINTER(Raw)
m=C.CDLL(C.util.find_library('mpfr'))
def bind(name,args,restype=C.c_int):
    f=getattr(m,'mpfr_'+name);f.argtypes=args;f.restype=restype;return f
init=bind('init2',[R,C.c_long],None)
clear=bind('clear',[R],None)
setstr=bind('set_str',[R,C.c_char_p,C.c_int,C.c_int])
div=bind('div',[R,R,R,C.c_int])
mul=bind('mul',[R,R,R,C.c_int])
gamma=bind('gamma',[R,R,C.c_int])
inv=bind('ui_div',[R,C.c_ulong,R,C.c_int])
pi=bind('const_pi',[R,C.c_int])
cos=bind('cos',[R,R,C.c_int])
power=bind('pow',[R,R,R,C.c_int])
getstr=bind('get_str',[C.c_void_p,C.POINTER(C.c_long),C.c_int,C.c_size_t,R,C.c_int],C.c_void_p)
free=bind('free_str',[C.c_void_p],None)
version=bind('get_version',[],C.c_char_p)
@contextmanager
def raw(n):
    a=[Raw() for _ in range(n)]
    for r in a:init(C.byref(r),P)
    try:yield a
    finally:
        for r in a:clear(C.byref(r))
def exact(r):
    e=C.c_long();p=getstr(None,C.byref(e),2,P,C.byref(r),RNDN);assert p
    try:s=C.string_at(p).decode('ascii')
    finally:free(p)
    if s=='0'*P:return Q(0)
    assert len(s)==P and s[0]=='1' and set(s)<={'0','1'}
    return Q(int(s,2))*Q(2)**(e.value-P)
def setq(dest,x,rounding):
    x=Q(x);assert x>=0
    assert max(x.numerator.bit_length(),x.denominator.bit_length())<P
    with raw(2) as (n,d):
        assert setstr(C.byref(n),str(x.numerator).encode(),10,RNDN)==0
        assert setstr(C.byref(d),str(x.denominator).encode(),10,RNDN)==0
        div(C.byref(dest),C.byref(n),C.byref(d),rounding)
    val=exact(dest)
    assert (val<=x if rounding==DOWN else val>=x)
def rgamma(x):
    assert x>=2
    with raw(2) as (a,b):
        setq(a,x,DOWN);setq(b,x,UP)
        assert exact(a)>=2
        gamma(C.byref(a),C.byref(a),DOWN);gamma(C.byref(b),C.byref(b),UP)
        inv(C.byref(a),1,C.byref(a),UP);inv(C.byref(b),1,C.byref(b),DOWN)
        return exact(b),exact(a)
def gamma_box(a,b,k):
    if k==0:
        return a*rgamma(b+1)[0],b*rgamma(a+1)[1]
    return rgamma(b*(k+1))[0],rgamma(a*(k+1))[1]
def xmax_upper(b):
    assert 1<b<=Q(8,5)
    with raw(3) as (r,t,e):
        setq(r,(b-1)/b,UP);pi(C.byref(t),UP)
        mul(C.byref(t),C.byref(t),C.byref(r),UP)
        assert 0<exact(t)<Q(6,5) # 3*pi/8<1.2<pi/2
        cos(C.byref(t),C.byref(t),DOWN)
        assert Q(3,8)<exact(t)<1
        inv(C.byref(t),1,C.byref(t),UP);setq(e,b,UP)
        power(C.byref(t),C.byref(t),C.byref(e),UP)
        return exact(t)
def certify(N=600,degree=5):
    assert degree%2==1
    step=Q(3,5*N);lowest=None;lowest_i=None;highest_x=Q(0)
    for i in range(N):
        a=1+i*step;b=a+step;X=xmax_upper(b);highest_x=max(highest_x,X)
        assert X<5 and X<a*(degree+2)
        coeff=[]
        for k in range(degree+1):
            lo,hi=gamma_box(a,b,k)
            coeff.append(lo if k%2==0 else -hi)
        # For each a in this cell, P(y) >= polynomial with these coefficients.
        # Scale y=X*v, 0<=v<=1; rational Bernstein coefficients.
        B=[sum(coeff[k]*X**k*Q(comb(j,k),comb(degree,k))
               for k in range(j+1)) for j in range(degree+1)]
        val=min(B);assert val>0,(i,a,b,val)
        if lowest is None or val<lowest:lowest=val;lowest_i=i
    assert lowest>Q(6,100) and highest_x<Q(47,10)
    print('MPFR',version().decode(),'precision',P,'cells',N,'degree',degree)
    print('global Bernstein lower floor (1e-12 units)',lowest*10**12//1,'cell',lowest_i)
    print('X upper ceil (1e-12 units)',-(-highest_x*10**12//1))
    print('PASS: strict continuum positivity on complete parameter/time domain')
def beta2_negative_witness():
    a,b,x=Q(8,5),Q(2),Q(14);n=24
    assert n%2==0 and a*(n+1)+b>x
    upper=Q(0)
    for k in range(n+1):
        lo,hi=rgamma(a*k+b)
        upper+=(hi if k%2==0 else -lo)*x**k
    assert upper < -Q(29,100000)
    print('E_(8/5,2)(-14) upper ceil (1e-12 units)',-(-upper*10**12//1))
if __name__=='__main__':
    certify();beta2_negative_witness()
