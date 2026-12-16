#!/usr/bin/env python3
"""Independent direct all-gcd rational-Dyck certificate, stdlib Python.
Optional C++ acceleration for the exact nonnegative coefficient calculation.
Acceptance uses only integers and rational arithmetic. No root approximations.
"""
from fractions import Fraction as F
from math import comb, factorial, isqrt
from pathlib import Path
import ctypes, sys, time
from dyck_small_and_frontier69 import exceptional
Q=10**12
D=F(170,139)

def ceil(x):return -((-x.numerator)//x.denominator)
def up(x):return ceil(x*Q)
def rootup(x,k):
    assert x>=0
    A=x.numerator*Q**k;B=x.denominator
    if k==2:
        m=isqrt(A//B);return m+(m*m*B<A)
    lo,hi=0,Q
    while hi**k*B<A:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**k*B<A:lo=m
        else:hi=m
    return hi if A else 0

def rad(x,k):return F(rootup(x,k),Q)
def radlo(x,k):return max(F(0),rad(x,k)-F(1,Q))
def mulup(x,y):return (x*y+Q-1)//Q

def atan_bounds(x,n):
    assert n%2==0 and 0<x<1
    p=sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n))
    return p,p+x**(2*n+1)/(2*n+1)
a,b=atan_bounds(F(1,5),16);c,d=atan_bounds(F(1,239),6)
PI0,PI1=F(3141592653589793,10**15),F(3141592653589794,10**15)
assert PI0<16*a-4*d<16*b-4*c<PI1
assert PI0>F(157,50) and PI1<F(22,7)
assert F(277,160)**2<3
assert F(7,15)+F(5,12)/PI0**2<F(7,12)
assert F(17,8)/(1+F(3,16)/PI0**2+F(3,40))>F(139,100)**2
assert (F(17,10)*F(8,5))**2<8
assert (F(3,2)*F(17,10))**6*F(32,9)<F(9,8)**6*512

def split(B,t):
    p,q=t.numerator,t.denominator
    l=[B[0]];r=[B[-1]]
    while len(B)>1:
        B=[(((q-p)*x[0]+p*y[0])//q, -(-((q-p)*x[1]+p*y[1])//q)) for x,y in zip(B,B[1:])]
        l.append(B[0]);r.append(B[-1])
    return l,r[::-1]

def bernstein(a,c,K):
    eta=F(4*a*c,(a+c)**2); ans=[]
    for r in range(1,K+1):
        d=r*c+r*(a-c)//2; B=[(0,0)]*(d+1)
        for j in range(r*c):
            v=F((-1)**j*comb(r*c,j+1)*comb(r*a-1,j),r*c*comb(d,j+1))
            B[j+1]=((v*Q).numerator//(v*Q).denominator,up(v))
        ans.append(split(B,eta)[0])
    return ans

def action(a,c,x):
    if x==0:return c*PI0,c*PI1
    if x==1:return F(0),F(0)
    ac=a*c;eta=F(4*ac,(a+c)**2);b=F((a-c)**2,4)
    q=F((a+c)**2,4)*(1-x)/x
    def G(y):return (y+b)*(1+(y+b)/ac)
    S0=F(2,3)*radlo(q**3,2);S1=F(2,3)*rad(q**3,2)
    lo=F(0);hi=F(0);K=32
    for i in range(K):
        l=F(i,K);u=F(i+1,K);v=u**3-l**3
        lo+=v/G(q*u*u);hi+=v/G(q*l*l)
    J=(a+c)*eta*rad((1-x)**3/x,2)/(3-2*eta-eta*x)
    return S0*lo,min(S1*hi,S1/G(0),J,c*PI1)

def cell(a,c,L,U,B,N):
    ac=a*c; M=ac*(a*a-c*c);eta=F(4*ac,(a+c)**2)
    A0=rad(F(27,4*M),3);A1=rad(F(729,256*M),3)
    C=rad(F(17,20)**4/(4*ac*ac*F((a+c)**2,4)*(1-U)/U),4) if U<1 else None
    unit=rad(eta*U/ac,2)
    w=[0]
    for r in range(1,N+1):
        z=min(up(unit/r),rootup((A0 if r<5 else A1)**3/r**4,3))
        if C is not None:z=min(z,rootup(C*C/r**3,2))
        if r<=len(B):
            p=max(max(abs(x),abs(y)) for x,y in B[r-1])
            if r*(a-c)%2:p=mulup(p,rootup(1-eta*L,2))
            z=min(z,p)
        w.append(z)
    def H(h):
        t=3*A1*rad(F(1,h),3)
        if C is not None:t=min(t,2*C*rad(F(1,h),2))
        return t
    tail=H(N); suff=[F(0)]*(N+1);suff[N]=tail
    for r in range(N-1,-1,-1):suff[r]=suff[r+1]+F(w[r+1],Q)
    lo=action(a,c,U)[0];hi=action(a,c,L)[1]
    shi=min(c*PI1-lo,(a+c)*eta*rad(U,2)/(1-eta*U))
    slo=max(F(0),c*PI0-hi)
    J=(PI0*(F(11,24) if slo>PI1/8 else F(1,3))/hi).__floor__()
    nmin=max(5,ceil(4*PI0/(3*hi)),ceil(5*PI0/(3*shi)))
    return w,A1,C,H,suff,lo,hi,slo,shi,J,nmin

def length_bound(S,H,J):
    assert 0<=S<7
    E=F(0)
    for k in range(1,13):
        tail=H(J//k)
        E+=rad(F((k+1)**3),2)/factorial(k)*min(S**k,k*S**(k-1)*tail)
    return D*(E+F(14**2,factorial(13))*S**13/(1-S/7))

def exponential(s):
    assert 0<=s<14
    return sum(s**j/factorial(j) for j in range(13))+s**13/factorial(13)/(1-s/14)

def tail_bounds(w,A,C,H,suff,J,nmin,N):
    S=suff[0]; N0=max(N,nmin)
    f=[Q];g=[Q];h=min(N,N0//2)
    for m in range(1,min(max(J,h),N)+1):
        f.append(sum(r*w[r]*f[m-r] for r in range(1,m+1))//(m*Q))
        g.append(-(-sum(r*w[r]*g[m-r] for r in range(1,m+1))//(m*Q)))
    X=exponential(S);bad=X-F(sum(f[:min(J,N)+1]),Q)
    moment=F(sum(r*w[r] for r in range(1,5)),Q*N0)+F(3,2)*A*rad(F(1,N0),3)+F(N*(N+1),2*Q*N0)
    if C is not None:moment=min(moment,2*C*rad(F(1,N0),2)+F(N*(N+1),2*Q*N0))
    B=D*(bad+moment*X*(S*S+5*S+4))
    E=F(0)
    if J<h:
        for m in range(J+1,h+1):E+=F(g[m],Q)*rad(F(N0**3,(N0-m)**3),2)
    B2=D*E+length_bound(S,H,max(J,h))
    return min(B,B2)

def cuts(a,c,lo,hi,slo,shi,nmin,N,J):
    out=[N]*(N+1)
    for n in range(nmin,N+1):
        kl=max(2,ceil(F(2,3)+n*lo/PI1),ceil(n*c+F(2,3)-n*shi/PI0))
        ku=min(n*c-1,(F(2,3)+n*hi/PI0).__floor__(),(n*c+F(2,3)-n*slo/PI1).__floor__())
        if kl>ku:continue
        ratio=F(11,24) if n*c-ku+F(2,3)>F(n,8) else F(1,3)
        out[n]=max(J,(ratio*n/(ku-F(2,3))).__floor__())
    return out

def finite_python(w,cut,N):
    f=[Q]+[0]*N;err=[0]*(N+1)
    for r in range(1,N+1):
        q=[0]*(N+1);v=Q
        for k in range(1,N//r+1):
            if k>1:v=-(-v*w[r]//(Q*k))
            for i in range(N+1-k*r):
                if f[i]:q[k*r+i]+=mulup(v,f[i])
        for n in range(r+1,N+1):
            if n-r>cut[n] and q[n]:err[n]+=mulup(rootup(F(n**3,r**3),2),q[n])
        for n in range(r,N+1):f[n]+=mulup(w[r],q[n])
    return max(err)
try:
    lib=ctypes.CDLL(str(Path(__file__).with_name('dyck_finite69.so')))
    fast=lib.dyck_finite69;fast.argtypes=[ctypes.POINTER(ctypes.c_uint64),ctypes.POINTER(ctypes.c_int),ctypes.c_int,ctypes.c_uint64];fast.restype=ctypes.c_uint64
    def finite(w,cut,N):return fast((ctypes.c_uint64*(N+1))(*w),(ctypes.c_int*(N+1))(*cut),N,Q)
    for N in (7,19,43):
        w=[0]+[Q//(3*r*r) for r in range(1,N+1)];cut=[(i*7)%11 for i in range(N+1)]
        assert finite(w,cut,N)==finite_python(w,cut,N)
except OSError:finite=finite_python

def check(a,c,L,U,B,N):
    w,A,C,H0,suff,lo,hi,slo,shi,J,nmin=cell(a,c,L,U,B,N)
    H=lambda h: suff[h] if h<=N else H0(h)
    S=suff[0]
    if S>=7:return None
    u=length_bound(S,H,J)
    if u<1:return u
    t=tail_bounds(w,A,C,H,suff,J,nmin,N)
    if t>=1:return None
    cut=cuts(a,c,lo,hi,slo,shi,nmin,N,J)
    f=D*F(finite(w,cut,N),Q)
    return max(f,t) if f<1 else None

def solve(a,c,K=0,Ns=(64,216,512,1000,1728,3000),depth=16):
    B=bernstein(a,c,K) if K else []
    stack=[(F(0),F(1),B,0)];ncell=0;worst=F(0);dmax=0;maxN=0
    while stack:
        L,U,B,d=stack.pop()
        for N in Ns if d>=3 else Ns[:1]:
            v=check(a,c,L,U,B,N)
            if v is not None:
                ncell+=1;worst=max(worst,v);dmax=max(dmax,d);maxN=max(maxN,N);break
        else:
            if d>=depth:return None,(L,U,d)
            X,Y=[],[]
            for b in B:
                l,r=split(b,F(1,2));X.append(l);Y.append(r)
            m=(L+U)/2
            stack.append((m,U,Y,d+1));stack.append((L,m,X,d+1))
    return (ncell,worst,dmax,maxN),None

if __name__=='__main__':
    pairs=[p for p in exceptional() if p[1]>=2]
    if len(sys.argv)>1:pairs=[(int(sys.argv[1]),int(sys.argv[2]))]
    cells=0;maxw=F(0);failed=[]
    for a,c in pairs:
        start=time.monotonic()
        z,fail=solve(a,c,K=0,Ns=(64,216,512),depth=5)
        if z is None:z,fail=solve(a,c,K=24 if (a,c)==(3,2) else 16,depth=18)
        if z is None:
            failed.append((a,c,fail));print('FAIL',a,c,fail,flush=True);continue
        cells+=z[0];maxw=max(maxw,z[1]);print(a,c,'PASS',z[0],float(z[1]),z[2],z[3],round(time.monotonic()-start,2),flush=True)
    print('TOTAL',len(pairs)-len(failed),'cells',cells,'worst',float(maxw),'failures',failed,flush=True)
    assert not failed and maxw<F(999,1000)
    if len(sys.argv)==1: assert len(pairs)==205 and cells==324
