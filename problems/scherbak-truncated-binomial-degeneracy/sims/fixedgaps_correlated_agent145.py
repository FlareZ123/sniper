#!/usr/bin/env python3
"""Rigorous parameter-uniform beta integral certificates for fixed coprime gaps.
Approximate polynomial roots only propose rational disk centers. Every disk,
coefficient error, integral bound and Taylor remainder is checked exactly.
"""
from fractions import Fraction as F
from math import isqrt, comb, gcd
import sys
import numpy as np
SCALE=10**8

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def smul(a,s):return (a[0]*s,a[1]*s)
def val(co,z):
    v=(F(0),F(0))
    for c in co[::-1]:v=add(mul(v,z),(c,F(0)))
    return v

def norms(z):
    n=z[0]**2+z[1]**2
    l=isqrt(n.numerator*SCALE*SCALE//n.denominator)
    return F(l,SCALE),F(l+1,SCALE)

def coeff(L,M,g,h):
    k=[F(0)]*(L+M-1)
    for i,x in enumerate(g):
        for j,y in enumerate(h):k[i+j]+=(M+i-j)*x*y
    return k

def blocks(L,M,a,q):
    g=[F(1)];h=[F(1)]
    for i in range(L-1):g.append(g[-1]*(1+F(L-i,a) if a else 1)*(F(q+L+1,q+1+i) if q else 1))
    for j in range(M-1):h.append(h[-1]*(1+F(L+M-j,a) if a else 1)*(F(q+L+1,q-M+1+j) if q else 1))
    return g,h

def bound(co,Z):return sum(abs(x)*Z**i for i,x in enumerate(co))
def deriv(co):return [i*co[i] for i in range(1,len(co))]
def sub(co,other):return [x-y for x,y in zip(co,other)]

def power_errors(A,Q,Z,R):
    # The beta expectation moment majorants: E[v^j] <= j!.
    delta=F(1,16);V=A*delta
    eta1=R+Z*Z*delta/2
    if eta1>=1:return None
    E0=Z*Z/(A*(1-eta1)**3)
    E1=(3*Z*Z/(1-eta1)**4+2*Z/(1-eta1)**3)/A
    if Q is not None and Q<=V:return E0,E1
    # Global exponential domination via third-order Taylor polynomial.
    eta0=Z if Z<1 else None
    for k in range(50,99):
        e=F(k,100)
        v0=2*(e-R);v1=2*e*e-Z*Z;v2=F(4,3)*e**3
        if v0>=0 and (v1>=0 or v1*v1<=4*v0*v2):
            if eta0 is None or e<eta0:eta0=e
            break
    if eta0 is None:return None
    qlow=max(V,Q) if Q is not None else V
    decay=1-2/qlow-eta0
    if decay<=0:return None
    n=int(decay*V)
    E0+=2/(decay*2**n)
    E1+=2*(V/decay+1/decay**2)/2**n
    return E0,E1

def f_series(Q,z,Z):
    # Scaled integer upper majorant for Taylor tail: upward rounding.
    assert Z<2
    H=2**80; t=H;N=0
    zn,zd=Z.numerator,Z.denominator
    while True:
        d=zd*(Q+N);t=(t*Q*zn+d-1)//d;N+=1
        if 2*Q*zn<=zd*(Q+N) and (2*N+2)*t*10**10<H:break
        assert N<20000
    # Exact fixed-point interval center; each complex multiplication has
    # error <=2/U, each ratio <=Z<2. Error in term j <=2^(j+1)/U.
    # The error in either sum (weighted or not) is <=2*N^2*2^N/U.
    U=2**(N+2*N.bit_length()+64)
    from math import lcm
    den=lcm(z[0].denominator,z[1].denominator)
    x=int(z[0]*den);y=int(z[1]*den)
    vr=U;vi=0;sr=U;si=0;dr=0;di=0
    for j in range(1,N):
        d=den*(Q+j-1)
        vr,vi=((vr*x-vi*y)*Q)//d,((vr*y+vi*x)*Q)//d
        sr+=vr;si+=vi;dr+=j*vr;di+=j*vi
    err=F(2*N*N*2**N,U)+F((2*N+2)*t,H)
    return (F(sr,U),F(si,U)),(F(dr,U),F(di,U)),err,N


def pmul(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):out[i+j]+=x*y
    return out

def prodlinear(cs):
    p=[F(1)]
    for c in cs:p=pmul(p,[F(1),F(c)])
    return p

def correlated(L,M,A,q,q0,g,h):
    # K is multiplied by a common positive y-denominator if q varies.
    # x=1/a, y=1/q. At x=y=0 it equals the simultaneous reference.
    gx=[prodlinear(range(L-i+1,L+1)) for i in range(L)]
    hx=[prodlinear(range(L+M-j+1,L+M+1)) for j in range(M)]
    n=L+M-2;out={}
    for i in range(L):
        for j in range(M):
            X=pmul(gx[i],hx[j])
            if q is None:
                # last denominator factors: 1-M+r, r=j..M-2, i.e. through -1.
                # range end must be 0 to include -1.
                Y=prodlinear([L+1]*(i+j)+list(range(i+1,L))+list(range(1-M+j,0)))
            else:Y=[g[i]*h[j]]
            for u,xc in enumerate(X):
                for v,yc in enumerate(Y):
                    if xc*yc==0:continue
                    k=out.setdefault((u,v),[F(0)]*(n+1))
                    k[i+j]+=(M+i-j)*xc*yc
    assert out.pop((0,0))==coeff(L,M,g,h)
    return [(F(1,A**u*q0**v),p) for (u,v),p in out.items()]

def perturb_taylor(terms,z,n):
    out=[F(0)]*(n+1)
    for weight,p in terms:
        for i in range(n+1):
            out[i]+=weight*norms(val([p[j]*comb(j,i) for j in range(i,n+1)],z))[1]
    return out

radii=[F(1,k) for k in [1000,500,250,125,100,80,60,50,40,30,25,20,16,12,10,8,6]]

def box(L,M,A,q,q0):
    # q=None denotes the infinite q>=q0 rectangle; else fixed q.
    g,h=blocks(L,M,None,q);gm,hm=blocks(L,M,A,q if q is not None else q0)
    k=coeff(L,M,g,h);km=coeff(L,M,gm,hm);ke=sub(km,k)
    assert all(x>=0 for x in ke)
    n=len(k)-1
    terms=correlated(L,M,A,q,q0,g,h)
    rr=np.roots([float(x/k[-1]) for x in k[::-1]])
    centers=[]
    for w in rr:
        x=F(round(w.real*10**6),10**6);y=F(round(w.imag*10**6),10**6)
        if abs(y)<F(1,10**5):y=F(0)
        centers.append((x,y))
    # Exact Taylor coefficients around each rational center.
    discs=[]
    for z in centers:
        ts=[norms(val([k[j]*comb(j,i) for j in range(i,n+1)],z)) for i in range(n+1)]
        margin=None
        perturb=perturb_taylor(terms,z,n)
        for r in radii:
            Z=norms(z)[1]+r
            if any(norms((z[0]-v[0],z[1]-v[1]))[0]<=2*r for v in centers if v!=z):continue
            if z[1] and abs(z[1])<=r:continue
            m=ts[1][0]*r-ts[0][1]-sum(ts[i][1]*r**i for i in range(2,n+1))-bound(perturb,r)
            if m>0:
                margin=m;break
        if margin is None:return False,('disk',q,z)
        discs.append((z,r,Z,margin))
    # Exact disjointness and count. (Centers with zero imag have real root.)
    if len(set(centers))!=n:return False,('duplicate',q,centers)
    for i,(z,r,Z,m) in enumerate(discs):
        for v,s,_,_ in discs[:i]:
            if norms((z[0]-v[0],z[1]-v[1]))[0]<=r+s:return False,('overlap',q,z,v)
    # Verify a conjugate-invariant set; only upper half-plane evaluated.
    assert set(centers)==set((x,-y) for x,y in centers)
    mins=None;maxN=0
    for z,r,Z,m in discs:
        if z[1]<=0:continue
        R=max(F(0),z[0]+r)
        if R>=1 or Z>=2:return False,('domain',q,z,r,Z,R)
        Q=q+L+1 if q is not None else None
        ee=power_errors(A,Q,Z,R)
        if ee is None:return False,('power',q,z,r,Z,R)
        E0,E1=ee
        aa=[(L-i)*g[i] for i in range(L)];am=[(L-i)*gm[i] for i in range(L)]
        ga=norms(val(g,z))[1];av=norms(val(aa,z))[1]
        if q is None:
            # Exact differential identity for F_Q, plus moment bounds.
            qmin=q0+L+1
            D=norms((1-z[0],-z[1]))[0]-r
            if D<=0:return False,('one',q,z)
            EF0=(1/(1-R)+1+Z/(1-R)**2)/(qmin*D)
            EF1=(EF0+2*Z/(qmin*(1-R)**3))/D
            EG=bound(sub(gm,g),Z);EA=bound(sub(am,aa),Z)
            # Uniform coefficient variation and localization, not cancellation assumption.
            G=ga+r*bound(deriv(g),Z)+EG;AG=av+r*bound(deriv(aa),Z)+EA
            lower=F(L)/(norms((1-z[0],-z[1]))[1]+r)**2
            error=AG*(E0+EF0)+G*Z*(E1+EF1)+EA/D+EG*Z/D**2
        else:
            EG=bound(sub(gm,g),Z)+r*bound(deriv(g),Z)
            EA=bound(sub(am,aa),Z)+r*bound(deriv(aa),Z)
            # Evaluate exact-reference J by fixed-point certified sums.
            f,df,err,N=f_series(Q,z,Z);maxN=max(maxN,N)
            J=add(mul(val(aa,z),f),mul(val(g,z),df))
            lower=norms(J)[0]-(av+ga)*err
            # Derivatives of F_Q along segment to center, bounded by moments.
            error=(av+EA)*(E0+r/(1-R)**2)+(ga+EG)*(Z*E1+r*(1/(1-R)**2+2*Z/(1-R)**3))+EA/(1-R)+EG*Z/(1-R)**2
        gap=lower-error
        if gap<=0:return False,('J',q,z,float(r),float(lower),float(error),float(E0),float(E1))
        if mins is None or gap<mins:mins=gap
    return True,(mins,min(m for _,_,_,m in discs),maxN)

def main():
    L,M,A,q0=map(int,sys.argv[1:]);assert gcd(L,M)==1 and A>0 and q0>M+1
    ok,data=box(L,M,A,None,q0)
    if not ok:print('FAIL large',L,M,A,q0,data);return 1
    print('large PASS',L,M,A,q0,tuple(float(x) if x is not None else None for x in data),flush=True)
    minimum=None;diskmin=None;maxN=0
    for q in range(M+1,q0):
        ok,data=box(L,M,A,q,q0)
        if not ok:print('FAIL small',L,M,A,q0,data);return 1
        m,d,N=data
        if m is not None and (minimum is None or m<minimum[0]):minimum=m,q
        if diskmin is None or d<diskmin[0]:diskmin=d,q
        maxN=max(N,maxN)
    print('PASS',L,M,A,q0,'boxes',q0-M-1,'min J',float(minimum[0]),minimum[1],'min disk',float(diskmin[0]),diskmin[1],'max terms',maxN)
    return 0
if __name__=='__main__':sys.exit(main())
