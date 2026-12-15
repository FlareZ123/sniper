#!/usr/bin/env python3
"""Centered-parameter Rouche and direct finite-beta differential bounds."""
from fixedgaps_correlated_agent145 import (
    F, comb, gcd, isqrt, np, add, mul, smul, val, norms, coeff,
    blocks, bound, deriv, sub, pmul, prodlinear, perturb_taylor, f_series,
)
from math import factorial
import sys

RADII=[F(1,k) for k in (10000,5000,2000,1000,500,250,125,100,80,60,50,40,30,25,20,16,12,10,8,6)]

def centered_terms(L,M,A,qlo,qhi=None):
    """For a>=A, qlo<=q<=qhi (or infinity), expand D(y)K at midpoint.
    D(y)=prod_{r=1}^{L-1}(1+r y) prod_{r=1-M}^{-1}(1+r y)>0.
    """
    x0=dx=F(1,2*A)
    yl=F(0) if qhi is None else F(1,qhi)
    yh=F(1,qlo);y0=(yl+yh)/2;dy=(yh-yl)/2
    gx=[prodlinear(range(L-i+1,L+1)) for i in range(L)]
    hx=[prodlinear(range(L+M-j+1,L+M+1)) for j in range(M)]
    n=L+M-2;out={}
    for i in range(L):
        for j in range(M):
            X=pmul(gx[i],hx[j])
            Y=prodlinear([L+1]*(i+j)+list(range(i+1,L))+list(range(1-M+j,0)))
            # Shift parameter polynomials to the exact midpoint.
            X=[sum(X[k]*comb(k,u)*x0**(k-u) for k in range(u,len(X))) for u in range(len(X))]
            Y=[sum(Y[k]*comb(k,v)*y0**(k-v) for k in range(v,len(Y))) for v in range(len(Y))]
            for u,xc in enumerate(X):
                for v,yc in enumerate(Y):
                    if xc*yc==0:continue
                    k=out.setdefault((u,v),[F(0)]*(n+1))
                    k[i+j]+=(M+i-j)*xc*yc
    k=out.pop((0,0));g,h=blocks(L,M,1/x0,1/y0)
    den=val(prodlinear(list(range(1,L))+list(range(1-M,0))),(y0,F(0)))[0]
    assert den>0 and k==[den*c for c in coeff(L,M,g,h)]
    # Normalize by the positive reference denominator; roots unchanged.
    return [c/den for c in k],[(dx**u*dy**v,[c/den for c in p]) for (u,v),p in out.items() if dx**u*dy**v]

def disks(L,M,A,qlo,qhi=None):
    k,terms=centered_terms(L,M,A,qlo,qhi);n=len(k)-1
    rr=np.roots([float(x/k[-1]) for x in k[::-1]])
    centers=[]
    for w in rr:
        x=F(round(w.real*10**6),10**6);y=F(round(w.imag*10**6),10**6)
        if abs(y)<F(1,10**5):y=F(0)
        centers.append((x,y))
    if len(set(centers))!=n:return None,('duplicate',centers)
    assert set(centers)==set((x,-y) for x,y in centers)
    out=[]
    for z in centers:
        ts=[norms(val([k[j]*comb(j,i) for j in range(i,n+1)],z)) for i in range(n+1)]
        pt=perturb_taylor(terms,z,n)
        for r in RADII:
            if any(norms((z[0]-v[0],z[1]-v[1]))[0]<=2*r for v in centers if v!=z):continue
            if z[1] and abs(z[1])<=r:continue
            m=ts[1][0]*r-ts[0][1]-sum(ts[i][1]*r**i for i in range(2,n+1))-bound(pt,r)
            if m>0:
                out.append((z,r,norms(z)[1]+r,m));break
        else:return None,('disk',qlo,qhi,z)
    for i,(z,r,Z,m) in enumerate(out):
        for v,s,_,_ in out[:i]:
            if norms((z[0]-v[0],z[1]-v[1]))[0]<=r+s:return None,('overlap',z,v)
    return out,None

def global_eta(Z,R):
    eta=Z if Z<1 else None
    for k in range(1,100):
        e=F(k,100);c0=2*(e-R);c1=2*e*e-Z*Z;c2=F(4,3)*e**3
        if c0>=0 and (c1>=0 or c1*c1<=4*c0*c2):
            if eta is None or e<eta:eta=e
            break
    return eta

def derivative_moments(A,Qmin,Z,R,N):
    """Upper bounds for all |C^(j)|, j=0..N, using positive beta moments."""
    eta=global_eta(Z,R)
    if eta is None:return None
    out=[F(factorial(j))/(1-eta)**(j+1) for j in range(N+1)]
    for delta in [F(1,k) for k in (8,16,32,64,128)]:
        eta1=R+Z*Z*delta/2
        if eta1>=1:continue
        V0=A*delta;decay=1-F(2)/max(F(Qmin),V0)-eta
        if decay<=0:continue
        n=int(decay*V0)
        for j in range(N+1):
            tail=sum(F(factorial(j),factorial(j-k))*V0**(j-k)/decay**(k+1) for k in range(j+1))/2**n
            b=F(factorial(j))/(1-eta1)**(j+1)+tail
            out[j]=min(out[j],b)
    return out

def tightened_moments(A,Qmin,Z,R,D,N=10):
    """Use exact differential recurrence to tighten crude derivative moments."""
    b=derivative_moments(A,Qmin,Z,R,N)
    if b is None:return None
    u=Z/Qmin+Z*Z/A
    ds=[D-F(abs(k-1),Qmin)-2*k*Z/A for k in range(N)]
    for _ in range(2*N+2):
        if ds[0]>0:b[0]=min(b[0],(1+u*b[1])/ds[0])
        for k in range(1,N):
            if ds[k]>0:b[k]=min(b[k],(k*b[k-1]+u*b[k+1])/ds[k])
        for k in range(N-1,0,-1):
            if ds[k]>0:b[k]=min(b[k],(k*b[k-1]+u*b[k+1])/ds[k])
    return b

def joint_box(L,M,A,qlo,qhi=None):
    ds,err=disks(L,M,A,qlo,qhi)
    if ds is None:return False,err
    g0=[F(1)]*L;d0=[F(L-i) for i in range(L)]
    gp,_=blocks(L,M,A,qlo);dp=[(L-i)*gp[i] for i in range(L)]
    Qmin=qlo+L+1
    mins=None
    for z,r,Z,margin in ds:
        if z[1]<=0:continue
        R=max(F(0),z[0]+r)
        D=norms((1-z[0],-z[1]))[0]-r;Dplus=norms((1-z[0],-z[1]))[1]+r
        if R>=1 or Z>=2 or D<=F(1,Qmin) or D<=2*Z/A:return False,('domain',qlo,qhi,z,r,Z,R,D)
        bm=tightened_moments(A,Qmin,Z,R,D)
        if bm is None:return False,('moments',qlo,qhi,z,r,Z,R)
        u=Z/Qmin+Z*Z/A
        E0=(Z/(Qmin*D)+u*bm[1])/(D-F(1,Qmin))
        E1=(E0+2*Z/(A*D**2)+u*bm[2])/(D-2*Z/A)
        EG=bound(sub(gp,g0),Z);ED=bound(sub(dp,d0),Z)
        G=min(bound(gp,Z),norms(val(g0,z))[1]+r*bound(deriv(g0),Z)+EG)
        AD=min(bound(dp,Z),norms(val(d0,z))[1]+r*bound(deriv(d0),Z)+ED)
        # Exact cancellation for the geometric-reference combination.
        eT=sum((L-i)*(gp[i]-gp[i-1])*Z**i for i in range(1,L))
        lower=(L-eT)/Dplus**2 if eT<L else F(0)
        err=AD*E0+G*Z*E1
        gap=lower-err
        if gap<=0:return False,('J',qlo,qhi,z,float(r),float(lower),float(err),float(E0),float(E1),[float(x) for x in bm[:3]])
        if mins is None or gap<mins:mins=gap
    return True,(mins,min(m for _,_,_,m in ds))

def certify(L,M,A,q0):
    out=[];attempts=0
    ok,x=joint_box(L,M,A,q0)
    if not ok:return None,('joint',q0,x)
    out.append((q0,None,x))
    def go(lo,hi):
        nonlocal attempts
        attempts+=1
        ok,y=joint_box(L,M,A,lo,hi)
        if ok:out.append((lo,hi,y));return None
        if lo==hi:return ('singleton',lo,y)
        m=(lo+hi)//2
        e=go(lo,m)
        if e:return e
        return go(m+1,hi)
    e=go(M+1,q0-1)
    if e:return None,e
    out.sort(key=lambda t:t[0]);last=M
    for lo,hi,x in out:
        assert lo==last+1
        if hi is not None:last=hi
    assert out[-1][1] is None
    ms=min(x[0] for _,_,x in out if x[0] is not None)
    md=min(x[1] for _,_,x in out)
    return out,{'intervals':len(out),'attempts':attempts,'min_J':float(ms),'min_disk':float(md)}

if __name__=='__main__':
    L,M,A,q0=map(int,sys.argv[1:]);assert gcd(L,M)==1 and A>=10 and q0>M+1
    result,info=certify(L,M,A,q0)
    if result is None:
        print('FAIL',L,M,A,q0,info,flush=True);sys.exit(1)
    print('PASS',L,M,A,q0,info,flush=True)
    print('intervals',[(lo,hi) for lo,hi,_ in result],flush=True)
