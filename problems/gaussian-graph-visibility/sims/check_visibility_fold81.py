#!/usr/bin/env python3
"""Exact fold normalizers and numerical independent harmonic visibility check.
The rational tests are exact; mpmath/scipy diagnostics are not interval proofs."""
from fractions import Fraction
from itertools import permutations
from math import factorial
import math
import mpmath as mp
import numpy as np
from scipy.optimize import brentq
from scipy.special import roots_legendre

def Iprod(k):
    z=Fraction(1,factorial(k))
    for j in range(1,k+1):
        for i in range(1,j):
            z*=Fraction(j-i,j+i)
    return z


def exact_normalizers():
    for k in range(1,9):
        val=Fraction(0)
        for p in permutations(range(1,k+1)):
            inv=sum(p[i]>p[j] for i in range(k) for j in range(i+1,k))
            s=0; den=1
            for n in p:
                s+=n; den*=s
            val+=Fraction((-1)**inv,den)
        assert val==Iprod(k)
        print("I",k,val)

def check_cubic_geometry():
    # Direct comparison of future branch ranges against factored criterion.
    n=48; count=0
    for i in range(1,n):
        r=Fraction(i,n)
        for j in range(i+1,n):
            s=Fraction(j,n)
            def H(x):return x**3/3-(r+s)*x*x/2+r*s*x
            hs,hr,h1=H(s),H(r),H(Fraction(1))
            for l in range(1,n):
                x=Fraction(l,n)
                if x in (r,s):continue
                hx=H(x)
                if x<r:
                    m=int(hs<hx<hr)+int(hs<hx<h1)
                    hidden=x>(3*r-s)/2
                    excess=hidden and hx<h1
                    # Discard exact branch endpoint heights (measure-zero in proof).
                    if hx in (hs,hr,h1):continue
                    assert bool(m)==hidden and (m==2)==excess
                elif x<s:
                    if hx in (hs,h1):continue
                    m=int(hs<hx<h1)
                    assert bool(m)==(hx<h1)
                else:
                    m=0
                count+=1
    print("exact branch range checks",count)

def analytic_integral_diagnostics():
    mp.mp.dps=50
    half=mp.mpf(".5")
    def f(q):
        return (3+2*q-mp.sqrt(max(mp.mpf(0),9-12*q-12*q*q)))/4 if q<half else mp.mpf(1)
    first=mp.mpf(3)/2*mp.quad(lambda q:min(q,half)/(1+q)**4,[0,half,mp.inf])
    second=mp.mpf(3)/2*mp.quad(lambda q:f(q)/(1+q)**4,[0,half,mp.inf])
    def g(q):return f(q)-q if q<half else half
    excess=half*mp.quad(lambda q:(mp.mpf("1.5")-g(q)+q)**-3-(mp.mpf("1.5")+q)**-3,[0,half,mp.inf])
    assert abs(first+second-(mp.mpf(5)/6-mp.mpf(2)/3*mp.log(2)))<mp.mpf("1e-40")
    assert abs(excess-mp.mpf(1)/18)<mp.mpf("1e-40")
    print("two-fold mean",mp.nstr(first+second,25),"excess",mp.nstr(excess,25))

glx,glw=roots_legendre(20)
def area_integral(R,theta,delta,l,u):
    if u<=l:return 0.
    z=(u+l)/2+(u-l)/2*glx
    return (u-l)/2*np.dot(glw,np.sqrt(1+(R*np.cos(theta+delta*z))**2))

def harm_loss(R,a,theta,delta,rootlist):
    # H(z) normalized by delta; cancellation-safe difference from H(0).
    def H(z):
        return R*(2*math.cos(theta+delta*z/2)*math.sin(delta*z/2)/delta)-a*z
    roots=sorted(x for x in rootlist if 0<x<1)
    if not roots:return 0.
    pts=[0.]+roots+[1.]
    heights=list(map(H,pts))
    num=0.
    for i in range(len(pts)-2):
        l,u=pts[i],pts[i+1]
        lval,uval=heights[i],heights[i+1]
        flo,fhi=min(heights[i+1:]),max(heights[i+1:])
        xlo=max(min(lval,uval),flo);xhi=min(max(lval,uval),fhi)
        if xhi<=xlo:continue
        def inv(v):
            if v==lval:return l
            if v==uval:return u
            return brentq(lambda z:H(z)-v,l,u,xtol=5e-14)
        p,q=sorted([inv(xlo),inv(xhi)])
        num+=area_integral(R,theta,delta,p,q)
    return num/area_integral(R,theta,delta,0.,1.)

def hphase(R,a,delta,n=30):
    gx,gw=roots_legendre(n)
    phi=math.acos(a/R)
    phases=[-phi,phi]
    acc=0.
    z=a/R/(math.sin(delta/2)/(delta/2))
    eq=[-math.acos(z),math.acos(z)] if z<1 else []
    for p in phases:
        q=phases[1] if p==phases[0] else phases[0]
        diff=(q-p)/delta
        cuts=[0.,1.]
        for k in [-diff,1-diff]+[(p+delta/2-h)/delta for h in eq]:
            if 0<k<1:cuts.append(k)
        cuts.sort()
        for lo,hi in zip(cuts[:-1],cuts[1:]):
            us=(lo+hi)/2+(hi-lo)/2*gx
            vals=[]
            for u in us:
                oth=u+diff
                roots=[u]+([oth] if 0<oth<1 else [])
                vals.append(harm_loss(R,a,p-delta*u,delta,roots)/len(roots))
            acc+=(hi-lo)/2*np.dot(gw,vals)
    return acc

def hmean(a,sigma,k,L,n=30):
    delta=k*L
    uc=a*a*math.tan(delta/2)**2/(2*sigma*sigma)
    # split near tangency, then logarithmic subdivisions for quadrature
    cuts=sorted(set([0.,uc, max(uc,1e-6),1e-5,1e-4,.001,.01,.1,1.,4.,12.,32.]))
    cuts=[x for x in cuts if x>=0]
    gx,gw=roots_legendre(n)
    ans=0.
    for lo,hi in zip(cuts[:-1],cuts[1:]):
        if hi-lo<1e-15:continue
        us=(lo+hi)/2+(hi-lo)/2*gx
        vals=[math.exp(-u)*hphase(math.sqrt(a*a+2*sigma*sigma*u),a,delta,n) for u in us]
        ans+=(hi-lo)/2*np.dot(gw,vals)
    return delta/(2*math.pi)*math.exp(-a*a/(2*sigma*sigma))*ans

def hcoeff(a,sigma,k):
    tau2=k*k*sigma*sigma
    K=k**4*a*a
    lam=k/math.pi*math.exp(-a*a/(2*sigma*sigma))
    return lam,lam*(-K/(432*tau2)+a*a*tau2/(72*sigma*sigma*(1+a*a))+tau2*(a*a-1)/(48*(1+a*a)**2))


def harmonic_diagnostic():
    a=.7;sigma=1.2;k=1.3
    lam,coeff=hcoeff(a,sigma,k)
    errors=[]
    print("harmonic cubic coefficient",coeff)
    for L in [.2,.1,.05,.025]:
        val=hmean(a,sigma,k,L,n=30)
        scaled=(val-lam*L/4)/L**3
        errors.append(abs(scaled-coeff))
        print("L",L,"loss",val,"scaled cubic",scaled)
    assert errors[-1]<2e-5 and all(b<a for a,b in zip(errors,errors[1:]))

if __name__=="__main__":
    exact_normalizers()
    check_cubic_geometry()
    analytic_integral_diagnostics()
    harmonic_diagnostic()
    print("PASS")
