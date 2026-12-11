#!/usr/bin/env python3
"""Exact radical-profile and collision-identity checks, plus optional large-k numerics."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
import sys


def plus(*args):
    n=len(args[0]); return [sum(a[i] for a in args) for i in range(n)]


def scale(a,c): return [c*x for x in a]


def mul(a,b):
    n=len(a); return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(n)]


def mon(n,i=0,c=1): return [F(c) if j==i else F(0) for j in range(n)]


def inv(a):
    out=[1/a[0]]
    for i in range(1,len(a)):
        out.append(-sum(a[j]*out[i-j] for j in range(1,i+1))/a[0])
    return out


def sqrt_unit(a):
    assert a[0]==1
    out=[F(1)]
    for i in range(1,len(a)):
        out.append((a[i]-sum(out[j]*out[i-j] for j in range(1,i)))/2)
    return out


def zd(a): return [i*x for i,x in enumerate(a)]


def kernel_polys(game,k,a,n):
    one,z=mon(n),mon(n,1)
    S=plus(*(mon(n,i) for i in range(k)))
    U=mul(z,S)
    q=a*a
    if game=='col':
        ell=plus(one,z,mon(n,k+1,-q))
        old,p=mon(n,c=0),one
        for _ in range(k):
            old,p=p,plus(mul(ell,p),scale(mul(z,old),-1))
        D=plus(p,scale(mul(z,old),-1))
        B0=mul(mon(n,2,2*q),old)
        alpha=plus(D,mul(S,B0))
        beta=scale(U,a)
        gamma=plus(mul(plus(one,scale(z,-1)),D),scale(mul(mon(n,k),B0),-1))
        delta=mon(n,k+1,a)
    elif game=='snort':
        alpha=plus(one,scale(mul(U,U),-q))
        beta=mon(n,c=0)
        gamma=plus(one,scale(z,-1),scale(mul(mul(U,z),plus(one,mon(n,k))),q))
        delta=scale(z,a)
    elif game=='cis':
        alpha,beta=one,scale(U,a)
        gamma,delta=plus(one,scale(z,-1)),mon(n,k+1,a)
    else: raise ValueError(game)
    return alpha,beta,gamma,delta


def radical_profiles(game,k,a,N):
    n=N+1; one=mon(n)
    alpha,beta,gamma,delta=kernel_polys(game,k,a,n)
    DD=sqrt_unit(plus(mul(gamma,gamma),scale(mul(delta,delta),-4)))
    h=scale(plus(gamma,DD),F(1,2))
    R=mul(delta,inv(h)); assert R[0]==0
    assert mul(h,plus(one,mul(R,R)))==gamma
    assert mul(h,plus(one,scale(mul(R,R),-1)))==DD
    assert mul(h,R)==delta
    powR=[one]
    for _ in range(N+1): powR.append(mul(R,powR[-1]))
    IDD=inv(DD)
    path={}
    cyc={}
    for j in range(N+1):
        path[j]=mul(IDD,plus(mul(alpha,powR[j]),mul(beta,plus(powR[abs(j-1)],powR[j+1]))))
        if j==0:
            cyc[j]=plus(one,scale(mul(zd(h),inv(h)),-1))
            if game=='col':
                cyc[j]=plus(cyc[j],[F(i*(i-1)*a*a) if 1<=i<=k else F(0) for i in range(n)])
        else:
            cyc[j]=mul(powR[j-1],zd(R))
            if j==1 and game in ('col','cis'):
                cyc[j]=plus(cyc[j],[F(i*a) if 1<=i<=k else F(0) for i in range(n)])
    return path,cyc


def literal(n,k,game,a):
    p,c=Counter(),Counter()
    for w in product(range(3),repeat=n):
        okp=okc=True
        for i in range(n):
            for j in range(i+1,n):
                if not w[i] or not w[j]: continue
                if game=='col' and w[i]!=w[j]: continue
                if game=='snort' and w[i]==w[j]: continue
                if j-i<=k: okp=False
                if min(j-i,n-j+i)<=k: okc=False
        d=w.count(1)-w.count(2); wt=a**(w.count(1)+w.count(2))
        if okp: p[d]+=wt
        if okc: c[d]+=wt
    return p,c


def collision_exact(k,u,v,s):
    z=u*v; d1,d2=1-u,1-v
    q=d1*d2/z**(k+1)
    a=1+z-q*z**(k+1)
    da=1-(k+1)*q*z**k
    old,p=F(0),F(1); oldp,pp=F(0),F(0)
    for _ in range(k):
        old,p,oldp,pp=p,a*p-z*old,pp,da*p+a*pp-old-z*oldp
    D=p-z*old; DD=pp-old-z*oldp
    B=s*z+2*q*z*z*old
    DB=s+4*q*z*old+2*q*z*z*oldp
    Q=(1-z)*D-z**k*B
    Qp=-D+(1-z)*DD-k*z**(k-1)*B-z**k*DB
    X,Y=d1/u**(k+1),d2/v**(k+1)
    assert Q==z**(k+1)*(q*D+X+Y-s)
    if u!=v:
        assert D/z**(k+1)==(Y-X)/(u-v)
    else:
        assert D/z**(k+1)==(1+k*d1)/u**(k+2)
    if s==X+Y:
        assert Q==d1*d2*D
        if D:
            assert z*(Qp*D-Q*DD)/(D*D)==(k+1)*d1*d2-(1+k*d1)*(1+k*d2)


def exact_checks():
    total=0
    for game in ('col','snort','cis'):
        for k in range(1,6):
            for a in (F(1),F(2),F(-1),F(1,2)):
                P,C=radical_profiles(game,k,a,8)
                for n in range(9):
                    p,c=literal(n,k,game,a)
                    for j in range(-n,n+1):
                        assert P[abs(j)][n]==p[j],(game,k,a,n,j,'path')
                        assert C[abs(j)][n]==c[j],(game,k,a,n,j,'cycle')
                        total+=2
            print(f'{game} k={k}: exact every-difference path/cycle PASS',flush=True)
    cases=0; derivatives=0
    for k in range(1,13):
        for u,v in product((F(1,3),F(1,2),F(2,3),F(3,4),F(4,5)),repeat=2):
            X,Y=(1-u)/u**(k+1),(1-v)/v**(k+1)
            for s in (F(0),F(-2),X+Y):
                collision_exact(k,u,v,s); cases+=1
            derivatives+=1
    print(f'PASS: {total} exact Laurent coefficient comparisons; {cases} independent-product identities; {derivatives} exact logarithmic derivative identities',flush=True)


def numerical():
    import mpmath as mp
    mp.mp.dps=85
    def single(k,x):
        d=mp.findroot(lambda d:mp.log(d)-(k+1)*mp.log1p(-d)-mp.log(x),mp.lambertw(x*(k+1))/(k+1),tol=mp.mpf('1e-77'))
        r=1-d; K=1+k*d
        return r,d/K,d*r/K**3
    def root(k,x,y):
        u,m1,v1=single(k,x); v,m2,v2=single(k,y); z0=u*v; q=x*y; s=x+y
        def H(t):
            z=z0*mp.exp(t); b=q*z**(k+1); a=1+z-b
            old,p=mp.mpf(0),mp.mpf(1)
            for _ in range(k): old,p=p,a*p-z*old
            D=p-z*old; B=s*z+2*q*z*z*old
            return 1-z-z**k*B/D
        t=mp.findroot(H,(m1*m2/2,2*m1*m2),tol=mp.mpf('1e-72'))
        assert 0<t<2/mp.mpf(k)**2 and abs(H(t))<mp.mpf('1e-60')
        return -mp.log(z0)-t,t,m1*m2,v1*v2
    for x,y in ((mp.mpf(1),mp.mpf(1)),(mp.mpf('0.5'),mp.mpf(2)),(mp.mpf(4),mp.mpf('0.2'))):
        print('activities',str(x),str(y),flush=True)
        for k in (20,100,500,2000,10000):
            _,t,m,v=root(k,x,y)
            if k<=2000:
                step=mp.mpf('1e-6')
                f=lambda i,j:root(k,x*mp.exp(i*step),y*mp.exp(j*step))[0]
                cov=(f(1,1)-f(1,-1)-f(-1,1)+f(-1,-1))/(4*step*step)
                print(k,'penalty/mu1mu2',mp.nstr(t/m,15),'cov/(-v1v2)',mp.nstr(-cov/v,15),flush=True)
            else: print(k,'penalty/mu1mu2',mp.nstr(t/m,15),flush=True)


if __name__=='__main__':
    exact_checks()
    if '--numerical' in sys.argv: numerical()
