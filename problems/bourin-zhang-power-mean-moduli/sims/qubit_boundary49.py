#!/usr/bin/env python3
"""Exact rational whole-domain norm certificate and upper witness, p=3/2.
Dependencies: SymPy 1.14.0, NumPy 2.3.5 (object arrays of Python integers only).
No numerical optimization or floating-point sign decisions are used.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, gcd, lcm
import numpy as np
import sympy as sp

LOW=Q(33517,9518)
HIGH=Q(5504,1563)


def quantities(q,u,R,z):
    p=sp.Rational(3,2);q=sp.Rational(q);r=q/p;f=sp.factor
    s=f((1-u*u)/(1+u*u));rho=u**3
    c=f((1-R)*(1+rho)/((1+R)*(1-rho)));D=f(1-c*c)
    L=[(1+rho)/(1+R),R*(1+rho)/(1+R)]
    sig=2/(1+u*u);tau=2*u*u/(1+u*u)
    a=[f((1+e*c)/2) for e in [1,-1]];b=[a[1],a[0]]
    Ls=[f(p*(a[i]/sig-b[i]*rho/tau)/L[i]) for i in [0,1]]
    Lc=[f(e*(1-rho)/(2*L[i])) for i,e in enumerate([1,-1])]
    Lss=[f(p*(p-1)*(a[i]/sig**2+b[i]*rho/tau**2)/L[i]) for i in [0,1]]
    Lsc=[f(e*p*(1/sig+rho/tau)/(2*L[i])) for i,e in enumerate([1,-1])]
    S=f((Ls[0]+z*Ls[1])/(p*(1+z)));C=f((Lc[0]+z*Lc[1])/(p*(1+z)))
    H=f((Lss[0]+z*Lss[1]+(r-1)*(Ls[0]**2+z*Ls[1]**2))/(p*(1+z))+(1-q)*S*S)
    I=f((Lsc[0]+z*Lsc[1]+(r-1)*(Ls[0]*Lc[0]+z*Ls[1]*Lc[1]))/(p*(1+z))+(1-q)*S*C)
    K=f((r-1)*(Lc[0]**2+z*Lc[1]**2)/(p*(1+z))+(1-q)*C*C)
    A=f(1-s*S-c*C);B=f(C/s);P=f(S-c*B);T=f((1-2*s*S)/(1-s*s));U=f(1-S*S/T)
    vals={'A':A,'P/s':f(P/s)}
    vals['E0']=f(A+B*s/c-D*B*B/U)
    vals['E1']=f(A+D*(K-I*I/H))
    vals['J0']=f(P/s+D/s**2*(K-(I-B)**2/H))
    vals['J1']=f(P/s+B/(s*c)-D*B*B/U)
    vals['X']=f(-B/c+D/s*(K-I*(I-B)/H)+D*B*B*(s-S/T)/U)
    return vals,H


def sign_polys():
    u,R,z=sp.symbols('u R z');v,w,y=sp.symbols('v w y')
    P=lambda a:sp.Poly(a,u,R,z,domain=sp.ZZ)
    vals,H=quantities(LOW,u,R,z)
    N={k:P(sp.fraction(a)[0]) for k,a in vals.items()}
    D={k:P(sp.fraction(a)[1]) for k,a in vals.items()}
    f1=R*(u**3-R)+z*(R*u**3-1)
    f2=R*(R*u**3-1)+z*(u**3-R)
    common=R*(z+1)*(u*u-u+1)*(u*u+u+1)
    assert D['A']==P(6*common)
    assert D['P/s']==P(6*common*(u+1)**2)
    de0=18*common*(R-1)*(u+1)**2*(u*u-u+1)*f1*f2
    assert D['E0']==P(de0) and D['J1']==P(de0*(u+1)**2)
    base=18*common*(u+1)**2*(u*u+1)**2*(u*u-u+1)
    hp=D['E1'].exquo(P(base))
    assert D['J0']==P(18*common*(u+1)**4*(u*u-u+1))*hp
    # H>0 by weighted-l_p convexity. This identity fixes hp's sign.
    positive_factor=sp.factor(H/hp.as_expr()*R**2*u*(u-1)**2*(u+1)**2*(z+1)**2*(u*u-u+1)**2*(u*u+u+1)**2/(u*u+1)**4)
    assert positive_factor.is_Rational and positive_factor>0
    assert D['E0']*D['J1']*hp**2==4*D['X']**2*P((u*u+u+1)**2)
    # E0 and J1 have negative denominators: 0<u^3<R<1, z>0.
    N['E0']=-N['E0'].exquo(P((u-1)**2))
    N['J0']=N['J0'].exquo(P((u-1)**2*(u*u+1)**2))
    N['J1']=-N['J1'];NX=N.pop('X').exquo(P(u-1))
    N['Gsimple']=N['E0']*N['J1']*hp**2-4*NX**2*P((u*u+u+1)**2)
    polys={}
    for name,poly in N.items():
        # u=vw, R=v^3, z=v^7*y. Exponent map is injective.
        a={(i+3*j+7*k,i,k):int(c) for (i,j,k),c in poly.terms()}
        assert len(a)==len(poly.terms())
        shifts=tuple(min(t[d] for t in a) for d in range(3))
        a={tuple(t[d]-shifts[d] for d in range(3)):c for t,c in a.items()}
        g=sp.Poly.from_dict(a,v,w,y,domain=sp.ZZ)
        for x in [v,w]:
            factor=sp.Poly(1-x,v,w,y,domain=sp.ZZ)
            while True:
                h,r=g.div(factor)
                if not r.is_zero:break
                g=h
        polys[name]={t:int(c) for t,c in g.terms()}
    return polys


def subst(poly,a,b,d,lo0,lo1,e,fixed=False):
    """v=(a+(b-a)*x)/d; y=linear lower chord+(1-chord)*eta.
    For fixed=True evaluate only the lower chord. Positive integer scale.
    """
    n=max(t[0] for t in poly);K=max(t[2] for t in poly)
    vp=[[comb(i,j)*a**(i-j)*(b-a)**j*d**(n-i) for j in range(i+1)] for i in range(n+1)]
    y1={(0,0):lo0,(1,0):lo1-lo0}
    if not fixed:y1.update({(0,1):e-lo0,(1,1):lo0-lo1})
    yp=[{(0,0):1}]
    for k in range(K):
        c=defaultdict(int)
        for (i,j),v in yp[-1].items():
            for (s,t),w in y1.items():
                if w:c[i+s,j+t]+=v*w
        yp.append(dict(c))
    yp=[{t:c*e**(K-k) for t,c in a.items() if c} for k,a in enumerate(yp)]
    pairs={}
    for i,j,k in poly:
        if (i,k) in pairs:continue
        c=defaultdict(int)
        for s,v in enumerate(vp[i]):
            if v:
                for (t,r),w in yp[k].items():c[s+t,r]+=v*w
        pairs[i,k]={t:c for t,c in c.items() if c}
    out=defaultdict(int)
    for (i,j,k),c in poly.items():
        for (s,r),v in pairs[i,k].items():out[s,j,r]+=c*v
    out={t:c for t,c in out.items() if c}
    sh=tuple(min(t[i] for t in out) for i in range(3))
    return {tuple(t[i]-sh[i] for i in range(3)):c for t,c in out.items()}


def transform(poly):
    """Integer-scaled tensor Bernstein coefficients, exact Python ints."""
    deg=tuple(max(t[i] for t in poly) for i in range(3))
    a=np.zeros(tuple(i+1 for i in deg),dtype=object)
    for t,c in poly.items():a[t]=int(c)
    for axis,n in enumerate(deg):
        C=[comb(n,i) for i in range(n+1)];L=lcm(*C)
        mat=np.array([[comb(k,i)*(L//C[i]) if i<=k else 0 for i in range(n+1)] for k in range(n+1)],dtype=object)
        b=np.moveaxis(a,axis,0);shape=b.shape
        a=np.moveaxis((mat@b.reshape(n+1,-1)).reshape(shape),0,axis)
    return a


def split(B,axis):
    """Dyadic de Casteljau: multiply all child coefficients by 2^n."""
    a=np.moveaxis(B,axis,0);n=a.shape[0]-1
    left=np.empty(a.shape,dtype=object);right=np.empty(a.shape,dtype=object)
    for j in range(n+1):
        scale=1<<(n-j);left[j]=a[0]*scale;right[n-j]=a[-1]*scale
        if j<n:a=a[1:]+a[:-1]
    return np.moveaxis(left,0,axis),np.moveaxis(right,0,axis)


def cert(B,maxdepth=26):
    todo=[(B,0)];leaves=checks=depth=0
    axes=[i for i in range(3) if B.shape[i]>1]
    while todo:
        a,d=todo.pop()
        if np.all(a>=0):
            leaves+=1;checks+=a.size;depth=max(depth,d);continue
        assert d<maxdepth,('subdivision limit',d)
        l,r=split(a,axes[d%len(axes)])
        todo.extend([(r,d+1),(l,d+1)])
    return leaves,checks,depth


def q_one():
    u,v,w,y=sp.symbols('u v w y')
    vals,_=quantities(Q(1),u,v**3,v**2)
    vals['G']=sp.factor(vals['E0']*vals['J1']+vals['E1']*vals['J0']-vals['X']**2)
    del vals['X'];total=0
    for name,expr in vals.items():
        n,d=sp.fraction(expr);n=n.subs(u,v*w);d=d.subs(u,v*w)
        at=d.subs({v:sp.Rational(1,2),w:sp.Rational(1,2)});assert at!=0
        if at<0:n,d=-n,-d
        for label,e in [('num',n),('den',d)]:
            poly=sp.Poly(e,v,w,y,domain=sp.QQ)
            scale=lcm(*(int(c.q) for c in poly.coeffs()))
            arr=transform({t:int(c*scale) for t,c in poly.terms()})
            leaves,checks,depth=cert(arr);assert leaves==1
            if label=='den':assert any(c>0 for c in arr.flat)
            total+=checks
    print('Q1_PASS',total,flush=True)


def lower():
    polys=sign_polys();total=0
    for name in ['A','P/s','E0','J0','J1','Gsimple']:
        B=transform(subst(polys[name],0,1,1,0,1,1))
        leaves,checks,depth=cert(B);assert leaves==1
        total+=checks
        print(name,tuple(i-1 for i in B.shape),checks,flush=True)
    # y=v^(2*LOW-7)=v^(204/4759), in [v,1].
    alpha=2*LOW-7;assert alpha==Q(204,4759)
    an,ad=alpha.numerator,alpha.denominator;e=1<<35
    @lru_cache(None)
    def floor(a,b):
        c=gcd(a,b);a//=c;b//=c
        if a==0:return 0
        if a==b:return e
        lo=0;hi=e+1;left=b**an;right=a**an*e**ad
        while hi-lo>1:
            m=(lo+hi)//2
            if m**ad*left<=right:lo=m
            else:hi=m
        assert lo**ad*left<=right<(lo+1)**ad*left
        return lo
    def e1(a,b,d,lo0,lo1):
        B=transform(subst(polys['E1'],a,b,d,lo0,lo1,e,fixed=True))
        return cert(B)
    n,c,d=e1(0,1,1,e,e);total+=c
    print('E1_UPPER',n,c,d,flush=True)
    intervals=[(0,4,32)]
    for a in range(4,32):
        if a==13:intervals.extend((i,i+1,1024) for i in range(416,448))
        else:intervals.append((a,a+1,32))
    assert Q(intervals[0][0],intervals[0][2])==0 and Q(intervals[-1][1],intervals[-1][2])==1
    assert all(Q(b,d)==Q(c,e0) for (a,b,d),(c,f,e0) in zip(intervals,intervals[1:]))
    leaves=checks=depth=0
    for a,b,d in intervals:
        lo0,lo1=(0,e//8) if a==0 else (floor(a,d),floor(b,d))
        n,c,h=e1(a,b,d,lo0,lo1);leaves+=n;checks+=c;depth=max(depth,h)
    assert len(intervals)==60
    print('E1_LOWER',len(intervals),leaves,checks,depth,flush=True)
    print('LOWER_PASS',LOW,total+checks,flush=True)


def upper():
    p=Q(3,2);q=HIGH;u=Q(27522068,10**8);R=Q(8163187,10**8);k=Q(39817348,10**7);zhi=Q(27890602521,10**13)
    s=(1-u*u)/(1+u*u);rho=u**3;c=(1-R)*(1+rho)/((1+R)*(1-rho));D=1-c*c
    sig=1+s;tau=1-s;lam=[];mu=[]
    for eps in [1,-1]:
        a=(1+eps*c)/2;b=1-a;L=a+b*rho
        Ls=p*(a/sig-b*rho/tau);Lc=eps*(1-rho)/2;Lss=p*(p-1)*(a/sig**2+b*rho/tau**2);Lsc=eps*p*(1/sig+rho/tau)/2
        d=(Lc-k*Ls)/L;lam.append(d/p)
        mu.append(1+(-s*Ls-c*Lc+D*(k*k*Lss-2*k*Lsc))/(p*L)+(1/p)*(1/p-1)*D*d*d)
    V=D*(lam[0]-lam[1])**2;r=q/p
    assert 0<u<1 and u**3<R<Q(1,8) and 0<zhi<Q(1,300)
    assert R**r.numerator<zhi**r.denominator
    assert mu[0]<-Q(1,10) and mu[1]>0 and 0<=V<3
    M=mu[0]+mu[1]+(q-1)*V;assert M>0
    assert mu[0]+M*zhi+mu[1]*zhi*zhi < -Q(1,10**10)
    assert HIGH-LOW==Q(1,14876634)
    print('UPPER_PASS',HIGH,'width',HIGH-LOW,flush=True)

if __name__=='__main__':
    q_one();lower();upper()
