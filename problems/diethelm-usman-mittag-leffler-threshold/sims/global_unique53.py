#!/usr/bin/env python3
"""Directed MPFR primitive enclosures; all interval and coverage decisions integer/rational."""
from ctypes import (CDLL, Structure, POINTER, byref, c_long, c_ulong, c_int,
                    c_char_p, c_void_p, create_string_buffer)
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
import argparse, time

BITS, PREC = 192, 384
S = 1 << BITS
UP, DOWN, NEAR = 2, 3, 0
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
mul2=proto(m,'mpfr_mul_2ui',[P,P,c_ulong,c_int])
div2=proto(m,'mpfr_div_2ui',[P,P,c_ulong,c_int])
getz=proto(m,'mpfr_get_z',[Z,P,c_int])
zinit=proto(g,'__gmpz_init',[Z],None)
zclear=proto(g,'__gmpz_clear',[Z],None)
zstr=proto(g,'__gmpz_get_str',[c_void_p,c_int,Z],c_void_p)
ops={name:proto(m,'mpfr_'+name,[P,P,c_int]) for name in ('gamma','exp','sin','cos','digamma')}
consts={name:proto(m,'mpfr_const_'+name,[P,c_int]) for name in ('pi','log2')}

@lru_cache(maxsize=131072)
def endpoint(name, x, upper):
    """x is exact dyadic numerator; return directed dyadic result."""
    r=UP if upper else DOWN
    a,b=Mpfr(),Mpfr();init(byref(a),PREC);init(byref(b),PREC)
    z=Mpz();zinit(byref(z))
    try:
        if name in consts:
            consts[name](byref(b),r)
        else:
            assert abs(x).bit_length()<=PREC
            assert setstr(byref(a),str(x).encode(),10,NEAR)==0
            assert div2(byref(a),byref(a),BITS,NEAR)==0
            ops[name](byref(b),byref(a),r)
        mul2(byref(b),byref(b),BITS,r)
        getz(byref(z),byref(b),r)
        buf=create_string_buffer(1024); zstr(buf,10,byref(z))
        return int(buf.value)
    finally:
        zclear(byref(z));clear(byref(a));clear(byref(b))

def ceildiv(x,y):
    assert y>0
    return -((-x)//y)

class I:
    __slots__=('l','h')
    def __init__(self,l,h=None,raw=False):
        if raw:
            self.l,self.h=l,h
        else:
            l=Q(l);h=l if h is None else Q(h)
            self.l=l.numerator*S//l.denominator
            self.h=ceildiv(h.numerator*S,h.denominator)
        assert self.l<=self.h
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(a.l+b.l,a.h+b.h,True)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l,True)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+I(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):b=I(b)
        v=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(v)//S,ceildiv(max(v),S),True)
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):b=I(b)
        if b.h<0:return (-a)/(-b)
        assert b.l>0
        return a*I(S*S//b.h,ceildiv(S*S,b.l),True)
    def __rtruediv__(a,b):return I(b)/a
    def pos(a):return a.l>0
    def neg(a):return a.h<0
    def sq(a):
        lo=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)//S
        return I(lo,ceildiv(max(a.l*a.l,a.h*a.h),S),True)
    def __repr__(a):return '[%g,%g]'%(a.l/S,a.h/S) # diagnostics only

PI=I(endpoint('pi',0,False),endpoint('pi',0,True),True)
LOG2=I(endpoint('log2',0,False),endpoint('log2',0,True),True)
def exp(a):return I(endpoint('exp',a.l,False),endpoint('exp',a.h,True),True)
def sin(a):
    assert -(PI.l//2)<=a.l<=a.h<=PI.l//2
    return I(endpoint('sin',a.l,False),endpoint('sin',a.h,True),True)
def cos(a):
    assert -(PI.l//2)<=a.l<=a.h<=PI.l//2
    lo=max(abs(a.l),abs(a.h));hi=0 if a.l<=0<=a.h else min(abs(a.l),abs(a.h))
    return I(endpoint('cos',lo,False),endpoint('cos',hi,True),True)
def pow2(a):return exp(a*LOG2)

def rgamma(p):
    # Gamma increasing on [3/2,infty). For lower arguments use recurrence.
    if p.l<3*S//2:return p*rgamma(p+1)
    lo=endpoint('gamma',p.l,False);hi=endpoint('gamma',p.h,True)
    assert lo>0
    return I(S*S//hi,ceildiv(S*S,lo),True)

def psi(p):
    # Digamma is strictly increasing on positive arguments.
    return I(endpoint('digamma',p.l,False),endpoint('digamma',p.h,True),True)

def absmax(a):return I(0,max(abs(a.l),abs(a.h)),True)

def jets(p,c,second=False):
    g=c*pow2(p-1);ell=LOG2-psi(p);gp=g*ell
    # 1/p <= psi'(p) <= 1/p+1/p^2 by integral comparison.
    inv=1/p;tri=I(inv.l,(inv+inv.sq()).h,True)
    gpp=g*(ell.sq()-tri)
    h=[I(1),(p-1)/2,(p-1)*(p-2)/4]
    hp=[I(0),I(Q(1,2)),(2*p-3)/4]
    hpp=[I(0),I(0),I(Q(1,2))]
    if second:return [gpp*h[j]+2*gp*hp[j]+g*hpp[j] for j in range(3)]
    return [(g*h[j],gp*h[j]+g*hp[j]) for j in range(3)]

def taylor_F(al,ah,bl,bh,A,B,C):
    ac=(al+ah)/2;bc=(bl+bh)/2
    AM=I(ac);BM=I(bc);da=I(-(ah-al)/2,(ah-al)/2);db=I(-(bh-bl)/2,(bh-bl)/2)
    V=[I(0) for _ in range(3)];DA=V[:];DB=V[:];R=V[:]
    for k in range(16):
        pm=AM*k+BM;p=A*k+B
        J=jets(pm,rgamma(pm));J2=jets(p,C[k],True)
        dp2=(da*k+db).sq()/2
        for j in range(3):
            v,d=J[j];sg=(-1)**k
            V[j]=V[j]+sg*v;DA[j]=DA[j]+sg*k*d;DB[j]=DB[j]+sg*d
            R[j]=R[j]+absmax(J2[j])*dp2
    p=A*16+B;g=C[16]*pow2(p-1);tail=[g,g*(p-1)/2,g*(p-1)*(p-2)/4]
    return [V[j]+DA[j]*da+DB[j]*db+I(-R[j].h,R[j].h,True)+I(0,tail[j].h,True) for j in range(3)]

def horner(C,x):
    y=I(0)
    for c in reversed(C):y=y*x+c
    return y

# Witnesses suggested numerically, independently certified by even truncation.
W=[(1300,1421,827),(1325,1463,854),(1350,1506,883),
   (1375,1551,917),(1400,1596,954),(1425,1643,994),
   (1450,1690,1039),(1475,1739,1087),(1500,1788,1140),
   (1525,1839,1198),(1550,1890,1261),(1575,1943,1329)]

def witnesses():
    for a,b,x in W:
        A=I(Q(a,1000));B=I(Q(b,1000));X=I(Q(x,100))
        # For k>=40, Gamma ratio >= ak+b > x, so even sum is upper.
        assert 40*Q(a,1000)+Q(b,1000)>Q(x,100)
        C=[rgamma(A*k+B)*((-1)**k) for k in range(41)]
        v=horner(C,X)
        assert v.neg(),(a,b,x,v)
        print('negative witness',a,b,x,v,'upper numerator',v.h,flush=True)

def early(A,B,C):
    # Exact y=x/2^a in [0,1], odd lower truncation.
    n=9
    X=pow2(A)
    p=[(C[k]*((-1)**k)*pow2(A*k)).l for k in range(n+1)]
    assert (A*n+B).l>X.h
    D=[sum(Q(p[k]*comb(j,k),comb(n,k)) for k in range(j+1)) for j in range(n+1)]
    stack=[(D,0)]
    while stack:
        d,dep=stack.pop()
        if min(d)>0:continue
        if max(d)<=0 or dep>=8:return False
        left=[];right=[]
        while d:
            left.append(d[0]);right.append(d[-1]);d=[(x+y)/2 for x,y in zip(d,d[1:])]
        stack.append((left,dep+1));stack.append((right[::-1],dep+1))
    return True

def boxcheck(al,ah,bl,bh):
    A=I(al,ah);B=I(bl,bh)
    assert B.l>0 and A.l>S and A.h<2*S
    theta=PI/A;d=cos(PI-theta);w=sin(PI-theta)
    z=2*w-(B-1)*theta
    if z.l < -(PI.l//2) or z.h>PI.l//2:return False,None
    cz=cos(z);sz=sin(z)
    # f, f', f'' at t=2. Odd truncation k=15 lower, even k=16 upper.
    # Magnitude ratios k>=15 <8/(ak+b)<1: 2^a<4, falling-factorial ratios <2.
    assert (A*15+B).l>16*S
    C=[rgamma(A*k+B) for k in range(17)]
    f,fp,fpp=taylor_F(al,ah,bl,bh,A,B,C)
    amp=A/2*exp(2*d)
    h=amp*f-cz
    hp=amp*(fp+d*f)+w*sz
    hpp=amp*(fpp+2*d*fp+d.sq()*f)+w.sq()*cz
    if not (h.pos() and hp.pos() and hpp.pos()):return False,(h,hp,hpp)
    if not early(A,B,C):return False,(h,hp,hpp)
    return True,(h,hp,hpp)

def beta_upper(a):
    if a<=Q(7,5):return Q(801,700)*a
    return min(Q(2),Q(20000,15991)*a)

def band(i):
    ai,bi,_=W[i];al=Q(ai,1000);ah=al+Q(1,40)
    return al,ah,Q(bi,ai),beta_upper(ah)

def cover(i):
    al,ah,ratio,bu=band(i)
    todo=[(al,ah,ratio*al,bu,0)]
    n=0;skips=0;maxdepth=0;mins=[None]*3
    while todo:
        l,r,b,c,dep=todo.pop()
        # Exact safe clipping: b*/a strictly increasing; upper bound via
        # b*(7/5)<1.602 or a_c>1.5991 and b*(a_c)=2.
        b=max(b,ratio*l)
        upper=(Q(801,700)*r if r<=Q(7,5) else min(Q(2),Q(20000,15991)*r))
        c=min(c,upper)
        if b>c:skips+=1;continue
        ok,vals=boxcheck(l,r,b,c)
        if ok:
            n+=1;maxdepth=max(maxdepth,dep)
            for k,v in enumerate(vals):mins[k]=v.l if mins[k] is None else min(mins[k],v.l)
            continue
        assert dep<30,('UNRESOLVED',i,l,r,b,c,vals)
        if r-l>=c-b:
            mid=(l+r)/2;todo.extend([(l,mid,b,c,dep+1),(mid,r,b,c,dep+1)])
        else:
            mid=(b+c)/2;todo.extend([(l,r,b,mid,dep+1),(l,r,mid,c,dep+1)])
    print('band',i,'leaves',n,'skips',skips,'max depth',maxdepth,'min h/hp/hpp dyadic numerators',mins,flush=True)
    return n

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--band',type=int);ap.add_argument('--witness-only',action='store_true');args=ap.parse_args()
    witnesses()
    if args.witness_only:return
    start=time.monotonic();n=0
    for i in ([args.band] if args.band is not None else range(len(W))):n+=cover(i)
    print('PASS',n,'leaves; seconds',round(time.monotonic()-start,1),flush=True)
if __name__=='__main__':main()
