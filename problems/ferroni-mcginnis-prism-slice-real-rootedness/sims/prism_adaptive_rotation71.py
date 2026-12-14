"""Exact interval certificate for adaptive complex rotations of Appell roots.
Floating-point values rank candidate phases and scales only. Acceptance is
strict rational arithmetic over an entire closed rectangle in (c,u).
"""
from fractions import Fraction as F
from math import isqrt, ceil
import sys
PI=F(157,50); SCALE=10**9
ELLS=tuple(F(i,20) for i in range(31))
KAPS=tuple(F(i,40) for i in range(16,31))

def slo(x):
    assert x>=0
    return F(isqrt(x.numerator*SCALE*SCALE//x.denominator),SCALE)
def shi(x):return slo(x)+F(1,SCALE)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    p=[x*y for x in a for y in b];return min(p),max(p)
def scale(a,s):return mul(a,(s,s))
def sq(a):
    l,h=a
    return (F(0) if l<=0<=h else min(l*l,h*h)),max(l*l,h*h)
def pos(a):return max(F(0),a[0]),max(F(0),a[1])
def sqrt(a):return slo(max(F(0),a[0])),shi(max(F(0),a[1]))
def inter(a,b):
    z=(max(a[0],b[0]),min(a[1],b[1]));assert z[0]<=z[1];return z

def umax(kind,c,N):
    l,h=c
    if kind=='su':return 2*(shi(F(3,2))-l)
    if kind=='sn':return 2*(shi(F(2))-l)
    if kind=='u1':return 2*(shi(1+F(1,N))-l)
    if kind=='u2':
        U=2*h/(1+F(2,N))
        if l>0 and l*l>F(1,N):U=min(U,1/(l+slo(l*l-F(1,N))))
        return U
    if kind=='n':
        d=1-F(1,N)
        # 2/(c+sqrt(c^2+d)) decreases on [-1,1].
        return 2*(shi(l*l+d)-l)/d
    raise ValueError(kind)

def radicals(c,u,amin,A):
    ss=inter(sub((F(1),F(1)),sq(c)),(F(0),F(1)));s=sqrt(ss)
    cu=mul(c,u);usq=sq(u);four=scale(mul(usq,ss),4)
    pairs=[]
    for a in range(amin,A+1):
        z=sub((F(a),F(a)),scale(cu,2));D=sqrt(add(sq(z),four))
        a2=scale(pos(sub(D,z)),F(a,2));b2=scale(pos(add(D,z)),F(a,2))
        # Rationalized form and standard rotation estimate sharpen A.
        den=add(D,z)
        if den[0]>0:
            a2=inter(a2,scale((four[0]/den[1],four[1]/den[0]),F(a,2)))
        a2=inter(a2,(F(0),usq[1]));pairs.append((a,sqrt(a2),sqrt(b2)))
    return s,pairs

def phase_data(T,b0,c,u,s,pairs,ell,rho):
    W=mul(u,sub(c,scale(s,ell)));X=sq(W);vm=F(0);vmax=F(0);M=F(0)
    for a,ar,br in pairs:
        V=sq(sub(ar,scale(br,ell)));vm=max(vm,V[1]/a);vmax=max(vmax,V[1])
        H=sub(X,V);M=max(M,abs(H[0]),abs(H[1]))
    vm=min(vm,rho*vmax)
    w=W[1]
    # Method 0: direct Appell estimate. Method 1: cone subadditivity,
    # lambda(W,U)<=lambda(W,0)+lambda(0,U), eliminates the base symbol.
    data=[]
    if w>=0:
        d=1-b0*T*w
        if d>0:
            Z=T/d;cap=T/d**2
            data.append((0,b0*Z*Z*X[1],cap*vm,Z*Z/(PI*PI),X[1],M))
    else:
        k=-w;Z=T/(1+k*T);m=min(T,1/k);cap=m/(1+k*m)**2
        data.append((0,b0*Z*Z*X[1],cap*vm,Z*Z/(PI*PI),X[1],M))
    d=1-2*b0*T*max(F(0),w)
    if d>0:
        # q/(q-1) <= b0. The v_i symbol now has no W dependence.
        Z=T/d;cap=T/d**2
        data.append((1,F(0),cap*vm,Z*Z/(PI*PI),F(0),vmax))
    return data

def exact_bound(data,kappa):
    method,base,cap,z,A,M=data;z=z/kappa**2
    d1=1-z*A;d2=1-z*M
    if d1<=0 or d2<=0:return None
    E1=1+F(2,3)*(1/d1-1);E2=1+F(2,3)*(1/(d1*d2)-1)
    return (base*E1+cap*E2)/(3*kappa*(1-kappa))

def candidate(T,b0,c,u,amin,A,rho):
    s,pairs=radicals(c,u,amin,A);best=None;score=float('inf')
    for ell in ELLS:
        for data in phase_data(T,b0,c,u,s,pairs,ell,rho):
            base,cap,z,x,m=map(float,data[1:])
            for k in KAPS:
                kf=float(k);d1=1-z*x/(kf*kf);d2=1-z*m/(kf*kf)
                if d1<=0 or d2<=0:continue
                v=(base*(1+2/3*(1/d1-1))+cap*(1+2/3*(1/(d1*d2)-1)))/(3*kf*(1-kf))
                if v<score:score=v;best=(data,k,ell)
    if best is None:return None,None,None
    data,k,ell=best;return exact_bound(data,k),(ell,data[0]),k

def certify(T,k0,N,amin,A,maxdepth=32):
    assert k0>=10000 and N>=2 and 1<=amin<=A
    assert T<(1 if amin==1 else F(1,2))
    b0=1+2/(F(k0,4)-1)
    for kind in (('u1','u2','su') if amin==1 else ('n','sn')):
        rho=F(N-2,k0) if kind in ('su','sn') else F(1,amin)
        c=(F(0),F(1)) if kind=='u2' else (F(-1),F(1));u=(F(0),umax(kind,c,N));stack=[(c,u,0)]
        cells=0;skips=0;worst=F(0);depth=0;used=set()
        while stack:
            c,u,d=stack.pop();U=umax(kind,c,N)
            if u[0]>U:skips+=1;continue
            u=(u[0],min(u[1],U));assert u[0]<=u[1]
            if kind in ('u1','u2') and c[0]>=0:
                # Extra disks with 1 <= gamma < 2 at deficit at least 2.
                admitted=False
                for g in (F(i,8) for i in range(9,16)):
                    delta=2-g;G=delta-delta*delta/N
                    # Concave in u; the minimum over the rectangle is at
                    # c=c_low and an endpoint u. Strict admission only.
                    if min(2*g*c[0]*x-(g*g-G)*x*x for x in u)>1:
                        admitted=True;break
                if admitted:skips+=1;continue
            v,ell,kap=candidate(T,b0,c,u,amin,A,rho)
            if v is not None and v<1:
                cells+=1;worst=max(worst,v);depth=max(depth,d);used.add((ell,kap));continue
            if d==maxdepth:
                print('ROTATION FAIL',T,k0,N,amin,A,kind,c,u,'bound',float(v) if v is not None else None,flush=True);return False
            # Bisect the widest normalized coordinate; clip u by the
            # analytic failure-region upper envelope at the next node.
            if c[1]-c[0]>=(u[1]-u[0])/2:
                m=(c[0]+c[1])/2;stack.append(((m,c[1]),u,d+1));stack.append(((c[0],m),u,d+1))
            else:
                m=(u[0]+u[1])/2;stack.append((c,(m,u[1]),d+1));stack.append((c,(u[0],m),d+1))
        print('ROTATION PASS',T,k0,N,amin,A,kind,'cells',cells,'skips',skips,'maxdepth',depth,'ceil/1000000',(worst.numerator*1000000+worst.denominator-1)//worst.denominator,'parameter pairs',len(used),flush=True)
    return True
if __name__=='__main__':assert certify(F(sys.argv[1]),*map(int,sys.argv[2:]))
