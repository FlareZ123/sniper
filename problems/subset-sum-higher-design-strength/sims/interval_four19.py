#!/usr/bin/env python3
"""Outward-rounded Decimal intervals. No float result is used as evidence."""
from decimal import Decimal as D, localcontext, getcontext, ROUND_CEILING
import math
getcontext().prec=42

def dec(a): return a if isinstance(a,D) else D(str(a))
class I:
    __slots__=('l','u')
    def __init__(self,l,u=None): self.l=dec(l); self.u=self.l if u is None else dec(u); assert self.l<=self.u
    @staticmethod
    def as_i(x):return x if isinstance(x,I) else I(x)
    def __add__(a,b):
        b=I.as_i(b); return I((a.l+b.l).next_minus(),(a.u+b.u).next_plus())
    __radd__=__add__
    def __neg__(a):return I(a.u.copy_negate(),a.l.copy_negate())
    def __sub__(a,b):return a+-I.as_i(b)
    def __rsub__(a,b):return I.as_i(b)+-a
    def __mul__(a,b):
        b=I.as_i(b); x=[a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u];return I(min(x).next_minus(),max(x).next_plus())
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I.as_i(b);assert b.l*b.u>0
        return a*I((1/b.u).next_minus(),(1/b.l).next_plus())
    def __rtruediv__(a,b):return I.as_i(b)/a
    def __pow__(a,n):
        assert isinstance(n,int) and n>=0
        r=I(1)
        for _ in range(n):r=r*a
        return r
    def sqrt(a):
        assert a.l>=0
        return I(a.l.sqrt().next_minus(),a.u.sqrt().next_plus())
    def ln(a):
        assert a.l>0
        return I(a.l.ln().next_minus(),a.u.ln().next_plus())
    def __repr__(a):return f'[{a.l},{a.u}]'

def fltcap(v,L0,L1,R0,R1,rho,mu=.6):
    s=math.log(v);k=(2*rho+6)/math.sqrt(v-1);sig=(1+2*mu-mu*mu)/2;ell=sig*math.log(rho)
    a10=4*L0+k;a20=8*L0+k*R0-2*s+11
    h=max(4*(math.log(R1/(8*L0+k*R1-2*s+11)+1/a10)+math.log(ell)+1.75)+.06,ell,2*math.log(2));H=h/ell+1/sig;om=2*(1+math.sqrt(1+1/(4*H*H)));th=math.sqrt(1+1/(4*H*H))+1/(2*H)
    C0=mu/(ell**3*sig)*(om/6+.5*math.sqrt(om**2/9+8*ell*om**1.25*th**.25/(3*math.sqrt(a10*a20)*math.sqrt(H))+4/3*(1/a10+1/a20)*ell*om/H))**2;C1=math.sqrt(C0*sig*om*th/(ell**3*mu));K=C0*(h+math.log(rho))**2*(4+k/L0);B=K*k
    if B>=1:return float('inf')
    A=.5+(math.log(11)+math.sqrt(om*th)*(h+math.log(rho))+max(0,math.log(C1*(h+math.log(rho))**2*(4*L1+k)*(8*L1+k*R1-2*s+11))))/L0+K*(8*L1-2*s+11)
    return A/(1-B)

def boxcap(v0,L0,L1,R0,R1,rho,mu):
    # rho, mu, L0, L1 are exact Decimal/integer input.
    assert 400000000<=v0 and 3001<=R0<=R1<=530000 and 1<rho<=v0
    assert L0>0 and L0<=L1 and 0<mu<1
    s0=I(I(v0).ln().l)
    mu=I(mu); sig=(1+2*mu-mu**2)/2; lr=I(rho).ln();ell=sig*lr
    k=I(((2*rho+6)/I(v0-1).sqrt()).u)
    a10=4*I(L0)+k;a20=8*I(L0)+k*R0-2*s0+11
    assert a10.l>1 and a20.l>1 and (a10*a20).l>=(ell**2).u
    h=I(max((4*((R1/(8*I(L0)+k*R1-2*s0+11)+1/a10).ln()+ell.ln()+I('1.75'))+I('.06')).u,ell.u,(2*I(2).ln()).u))
    H=h/ell+1/sig;om=2*(1+(1+1/(4*H**2)).sqrt());th=(1+1/(4*H**2)).sqrt()+1/(2*H)
    C0=mu/(ell**3*sig)*(om/6+I('.5')*(om**2/9+8*ell*om*om.sqrt().sqrt()*th.sqrt().sqrt()/(3*(a10*a20).sqrt()*H.sqrt())+I(4)/3*(1/a10+1/a20)*ell*om/H).sqrt())**2
    C1=(C0*sig*om*th/(ell**3*mu)).sqrt();K=C0*(h+lr)**2*(4+k/L0);B=K*k
    if B.u>=1:return None
    A=I('.5')+(I(11).ln()+(om*th).sqrt()*(h+lr)+I(max(D(0),(C1*(h+lr)**2*(4*I(L1)+k)*(8*I(L1)+k*R1-2*s0+11)).ln().u)))/L0+K*(8*I(L1)-2*s0+11)
    return (A/(1-B)).u

def best(v0,L0,L1,R0,R1):
    # Floating selection of candidate parameters, independently verified below.
    s=math.log(v0);l0=float(L0);l1=float(L1)
    rs=set(max(2,round(math.exp(j/5))) for j in range(10,round(s*2.5)))
    # We try several mu values, theorem allows 1/3 <= mu <= 1.
    candidates=sorted((fltcap(v0,l0,l1,R0,R1,r,mu/10),r,mu) for r in rs for mu in [5,6,7])
    for _,rho,m in candidates[:3]:
        c=boxcap(v0,L0,L1,R0,R1,rho,D(m)/10)
        if c is not None:return c
    return D(R1)

def ceil(x):return int(x.to_integral_value(rounding=ROUND_CEILING))

def bound(orientation,Rlo,Rhi,Vhi,ratio=10,verbose=False):
    v0=400000000;maxr=0;maxv=0;boxes=0;last=0
    while v0<=Vhi:
        v1=min(Vhi,(v0*(ratio+1)+ratio-1)//ratio)
        Lmin=I(v0).ln().l
        Lmax=(2*I(v1).ln()).u if orientation=='upper' else (4*I(v1).ln()+I(16).ln()).u
        L0=Lmin;cap=0
        # Real constraints apply to integral R. Complement lower bound follows from v <= 4R^2+6R+4.
        rl=Rlo
        rl=max(rl,(math.isqrt(max(0,v0-2))-1)//2-1)
        if rl<=Rhi:
            while L0<Lmax:
                L1=min(Lmax,L0+D(2));c=best(v0,L0,L1,rl,Rhi);boxes+=1
                cap=max(cap,min(Rhi,ceil(c)))
                L0=L1
            if cap>=rl and (4*cap**2+(0 if orientation=='upper' else 6*cap+4)>=v0):
                maxr=max(maxr,cap);maxv=v1
        if verbose and (last==0 or v0>=2*last):print(orientation,v0,v1,rl,cap,flush=True);last=v0
        v0=v1+1
    print('BOUND',orientation,'Rhi',Rhi,'Vhi',Vhi,'=>',maxr,maxv,'boxes',boxes,flush=True)
    return maxr,maxv
if __name__=='__main__':
    for o in ['upper','comp']:
        R=529999;V=10**10 if o=='upper' else 3*10**10
        for i in range(5):
            R,V=bound(o,10000,R,V,ratio=10,verbose=False)
