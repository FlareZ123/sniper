"""Exact sharper Appell certificate for clipped prism slices.
All interval acceptance uses fractions; see the companion proof.
q=0 denotes the infinite-series majorant (not a degree-zero polynomial).
"""
from fractions import Fraction as F
from math import factorial, isqrt, prod
from functools import lru_cache
import sys
PI=F(157,50); SCALE=10**9
KAPPAS=tuple(F(i,40) for i in (20,22,24,26,21,23,25,27,19,28))

def slo(x):
    assert x>=0
    return F(isqrt(x.numerator*SCALE*SCALE//x.denominator),SCALE)
def shi(x):return slo(x)+F(1,SCALE)

@lru_cache(None)
def ratios(q):
    J=q//2 if q else 8
    s=[F(1,factorial(2*j+1)) for j in range(J+1)]
    c=[F(0)]
    for j in range(1,J+1):
        c.append(s[j]-sum((i*c[i]*s[j-i] for i in range(1,j)),F(0))/j)
    if q:
        p=q-1
        return [6*j*abs(c[j])*F(prod(range(p-2*j+2,p+1)),p**(2*j-1)) for j in range(1,J+1)]
    return [6*j*abs(c[j]) for j in range(1,J+1)]

def fcap(U,l,h,a):return (shi(a*a-4*a*l*U+4*U*U)+2*h*U-a)/2

def data(T,N,a,rho,chi,kind,l,h,b0,b1):
    # b1<=b<=b0. For a fixed q take b1=b0=(q+1)/(q-1).
    if kind=='u1+':U=2*(shi(1+F(1,N))-l)
    elif kind=='u2+':
        U=2*h/(1+F(2,N))
        if l*l>F(1,N):U=min(U,1/(l+slo(l*l-F(1,N))))
    elif kind=='n+':U=2/(l+slo(l*l+1-F(1,N)))
    elif kind=='u-':U=2*(shi(1+F(1,N))+h)
    elif kind=='n-':
        d=1-F(1,N);U=2*(shi(h*h+d)+h)/d
    elif kind=='s+':U=2*(F(10,7)-l)
    elif kind=='s-':U=2*(F(10,7)+h)
    else:raise ValueError(kind)
    if kind.endswith('+'):
        d=1-b0*h*T*U
        if d<=0:return None
        W=T*U/d
        cap=rho*U*U
        if kind!='s+':cap=min(cap,chi*fcap(U,l,h,a))
        return W,T*cap/(d*d)
    W=T*U/(1+b1*l*T*U)
    Wstar=min(W,1/(2*b1*l)) if l>0 else W
    cap=rho*U
    if kind!='s-':cap=min(cap,chi*fcap(U,-h,-l,a)/U)
    return W,cap*Wstar*(1-b1*l*Wstar)

# Difference quotient in a=c^2: for odd j, convex in v; for even j,
# monotone, so signed extrema occur at v=0 or 1. Keep cancellation of
# the positive Q term against negative even differences.
def normalized_bound(q,W,cap,l,h,b0,kappa):
    A=h*h; L=l*l; M=max(A,1-L); Z=(W/kappa)**2
    base=b0*W*W
    out=F(0);zp=F(1);J=len(ratios(q))
    for j,ratio in enumerate(ratios(q),1):
        pos=base*A**j+cap*j*A**(j-1)
        if j%2==0:
            val=max(pos,cap*max(F(0),(1-L)**j-L**j))
        else:
            val=max(pos,base*A**j+cap*max(A**j+(1-A)**j,L**j+(1-L)**j))
        out+=ratio*zp*val
        zp*=Z
    if not q:
        zz=Z/(PI*PI);x=zz*A;y=zz*M
        if x>=1 or y>=1:return None
        # All omitted zeta ratios <=2/3; use the original telescoping
        # majorant for the infinite remainder only.
        t1=x**J/(1-x)
        finite=sum(sum(x**(i-j)*y**j for j in range(i+1)) for i in range(J))
        t2=1/((1-x)*(1-y))-finite
        assert t2>=0
        out+=F(2,3)*(base*A*t1+cap*t2)
    return out/(3*kappa*(1-kappa))

@lru_cache(None)
def group(q,T,N,a,rho,chi,depth=12,b0=None,b1=None,kinds=None):
    if b0 is None:b0=F(q+1,q-1)
    if b1 is None:b1=b0
    if kinds is None:kinds=('u1+','u2+','u-') if a==1 else ('n+','n-')
    cells=0;worst=F(0)
    for kind in kinds:
        stack=[(F(0),F(1),0)]
        while stack:
            l,h,d=stack.pop();D=data(T,N,a,rho,chi,kind,l,h,b0,b1);v=None
            if D is not None:
                for kap in KAPPAS:
                    v=normalized_bound(q,*D,l,h,b0,kap)
                    if v is not None and v<1:break
            if v is not None and v<1:
                cells+=1;worst=max(worst,v);continue
            if d==depth:return False,cells,worst
            mid=(l+h)/2;stack.append((mid,h,d+1));stack.append((l,mid,d+1))
    return True,cells,worst

def tail(q,k0):
    assert k0>2*q
    T=F(q-1,k0);total=0;worst=F(0)
    for r in range(1,k0+1):
        for a in (1,2):
            rho=min(F(r,k0),F(1,a)) if r<k0 else F(1,a)
            ok,c,w=group(q,T,r+1,a,rho,F(1))
            if not ok:print('SHARP TAIL FAIL',q,k0,r,a,c,float(w),flush=True);return False
            total+=c;worst=max(worst,w)
    print('SHARP TAIL PASS',q,k0,'groups',2*k0,'cells',total,'max ceil/1000000',(worst.numerator*1000000+worst.denominator-1)//worst.denominator,flush=True)
    return True

def finite_group(q,k,C,r,a):
    D=2*k-C
    if D<=2*q:return False,0,F(0)
    return group(q,F(q-1,D),r+1,a,F(r,D),F(C,D),10)

def uniform(T,k0,N0):
    assert k0>=10000 and N0>=2
    # q<=k/4 is an inherited theorem. Otherwise b=(q+1)/(q-1)
    # is bounded by the following number; t=(q-1)/(2k-C)<=T.
    b0=1+2/(F(k0,4)-1);b1=F(1);rho=F(N0-2,k0)
    total=0;worst=F(0)
    for a,N,rr,kinds in ((1,2,rho,('s+','s-')),(1,N0,F(1),('u1+','u2+','u-')),(2,N0,F(1,2),('n+','n-'))):
        ok,c,w=group(0,T,N,a,rr,F(1),14,b0,b1,kinds)
        print('UNIFORM GROUP',T,k0,N0,kinds,ok,c,float(w),flush=True)
        if not ok:return False
        total+=c;worst=max(worst,w)
    print('UNIFORM PASS',T,k0,N0,'cells',total,'max ceil/1000000',(worst.numerator*1000000+worst.denominator-1)//worst.denominator,flush=True)
    return True

if __name__=='__main__':
    if sys.argv[1]=='tail':assert tail(int(sys.argv[2]),int(sys.argv[3]))
    elif sys.argv[1]=='uniform':assert uniform(F(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]))
    else:raise ValueError(sys.argv)
