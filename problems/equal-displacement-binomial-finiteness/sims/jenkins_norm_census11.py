#!/usr/bin/env python3
"""Exact rational interval census for centered Jenkins lattice, see manuscript."""
from fractions import Fraction as F
from math import isqrt, floor, ceil
import argparse

class I:
    __slots__=('l','u')
    def __init__(self,l,u=None):
        self.l=F(l);self.u=self.l if u is None else F(u)
        assert self.l<=self.u
    @staticmethod
    def as_i(x): return x if isinstance(x,I) else I(x)
    def __add__(a,b):
        b=I.as_i(b);return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a):return I(-a.u,-a.l)
    def __sub__(a,b):return a+-I.as_i(b)
    def __rsub__(a,b):return I.as_i(b)+-a
    def __mul__(a,b):
        b=I.as_i(b);v=(a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u);return I(min(v),max(v))
    __rmul__=__mul__
    def inv(a):
        assert a.l*a.u>0;return I(1/a.u,1/a.l)
    def __truediv__(a,b):return a*I.as_i(b).inv()
    def __rtruediv__(a,b):return I.as_i(b)*a.inv()
    def abs(a):
        return I(0,max(-a.l,a.u)) if a.l<=0<=a.u else I(min(abs(a.l),abs(a.u)),max(abs(a.l),abs(a.u)))
    def __repr__(a):return f'[{a.l},{a.u}]'

def B(c,j): return 2*((46488*j-63000)*c-22375*j+12363)/2625
def Cprime(j):return F(-361152000*j*j+11225021184*j,172265625)
def C(c,j): return Cprime(j)*c+F(717265625*j*j+2774051550*j+5295736809,172265625)
def D3(c,j):
    return 64*((247166812500*j**3-13517875105200*j*j+25608725359308*j)*c-150244140625*j**3-1247756915625*j*j-26245638698850*j+14098693871808)/11304931640625

def cert(Vmax,T0):
    S=10**40;w=F(1,T0*T0);g=16*Vmax**4*w
    assert Vmax<=F(T0,100) and g<F(1,100)
    assert F(Vmax**4,3*T0*T0)<F(1,24)-F(1,50)
    assert 384*Vmax**4*w<48
    jmin=-((25*Vmax*Vmax+48*Vmax)//48)-1
    outside=cases=certified=eq_excluded=0;bad=[];n_candidates=0
    for j in range(jmin,1):
        disc=2304-4800*j
        m=isqrt(disc*S*S);sl=F(m,S);su=F(m+1,S) if m*m!=disc*S*S else sl
        for sg in (-1,1):
            v0=(I(-48)+sg*I(sl,su))/50
            av=v0.abs()
            if av.u+g<F(3,2) or av.l-g>Vmax:
                outside+=1;continue
            cases+=1
            V=min(F(Vmax),av.u+g)
            assert av.l>0
            r=v0.inv()
            L=-2625*C(r,j)
            c0=-B(r,j)/(96*j*r+48)
            M=-2625*(Cprime(j)*c0+D3(r,j))
            E=8*10**9*V**8
            err=E*w*w
            lo=L.l+min(F(0),M.l*w)-err
            hi=L.u+max(F(0),M.u*w)+err
            nl,nh=ceil(lo),floor(hi)
            live=[]
            for k in range(nl,nh+1):
                if L.l==L.u==k and (M.l>E*w or M.u<-E*w):
                    eq_excluded+=1;continue
                live.append(k)
            if not live:certified+=1
            else:
                n_candidates+=len(live)
                bad.append((j,sg,v0,L,M,E,live))
    assert outside+cases==2*(1-jmin)
    print(f'V={Vmax} T0={T0} jmin={jmin} outside={outside} branches={cases} excluded={certified} exact_limit_excluded={eq_excluded} remaining_branches={len(bad)} remaining_K={n_candidates}')
    return bad

def frontier(V,Q):
    def ok(t):
        x=t*t//V
        return Q>x+2*t and (Q-x-2*t)*(Q-2*t)>(x+t)*(x+2*t)
    l,h=0,1
    while ok(h):h*=2
    while h-l>1:
        m=(l+h)//2
        if ok(m):l=m
        else:h=m
    assert ok(l) and not ok(l+1)
    return l

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('V',type=int);ap.add_argument('T0',type=int);a=ap.parse_args()
    bad=cert(a.V,a.T0)
    for j,sg,v,L,M,E,K in bad[:20]:print('RESIDUAL',j,sg,'v',float(v.l),'L',float(L.l),'M',float(M.l),'K',K[:10])
    if bad:print('INCOMPLETE')
    else:
        print('COMPLETE: no nontrivial point in band')
        print('refereed, conditional community frontiers:',frontier(a.V,3999999999999999887),frontier(a.V,99999999999999999989))
