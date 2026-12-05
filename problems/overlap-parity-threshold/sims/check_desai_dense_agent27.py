#!/usr/bin/env python3
"""Reproducible diagnostics for lower-half boundary/saddle and unequal odds.
Exact Fraction sums; mpmath for asymptotic comparisons, scipy optional for
Jacobi eigenvalue checks. Not a premise of the analytic proof."""
from fractions import Fraction as F
from math import comb
import mpmath as mp
mp.mp.dps = 80

def coeffs(n,k,l):
    return [comb(l,m)*comb(n-l,k-m) for m in range(k+1)]
def weight(k,l,m):
    a,b=k-m,l-m
    return (F(m)+F(a*(a-1)+b*(b-1),m+1)+F(2*(k*l-m*m),m))/(m+2)
def partial(k,l,m):
    return 1+F(k*l,m)+F(k*k+l*l+k+l,m+1)-F(k*k+l*l+k*l+3*k+3*l+2,m+2)
def exactT(n,k,l):
    return sum(((-1)**m*coeff*weight(k,l,m) for m,coeff in enumerate(coeffs(n,k,l)) if m>=2),F(0))
def mpf(x):
    return mp.mpf(x.numerator)/x.denominator

def boundary(n,k,l):
    q=mp.mpf(k*l)/(n-k-l+1)
    D=mp.mpf(k*k+l*l+4*k*l-3*k-3*l+2)/6
    C0=mp.mpf(comb(n-l,k))
    return C0*(D*q-k*l*(mp.log(q)+mp.euler)+mp.mpf(-k*k-l*l+k*l+k+l)/2)
def saddle(n,k):
    a=mp.mpf(k)/n;u=1-a
    z=(1-2*a+mp.sqrt(1-8*a+8*a*a))/(2*u)
    B=u*z/(1+z)**2-a*z/(1-z)**2
    L=(1+z)**(n-k)*(1-z)**k*z**(-k)/mp.sqrt(2*mp.pi*n*B)
    return 2*mp.re((2/z-1)**2*L)
def h0(a):
    return (1-a)*mp.log(1-a)-a*mp.log(a)-(1-2*a)*mp.log(1-2*a)

def check_finite():
    c=0
    for k in range(2,31):
        for l in range(k,41):
            for m in range(2,k+1):
                assert weight(k,l,m)==partial(k,l,m);c+=1
    print('exact unequal weight identities',c,'PASS')
    try:
        import numpy as np
        from scipy.linalg import eigh_tridiagonal
    except ImportError:
        print('scipy unavailable; skip spectral diagnostic');return
    c=0
    for n in range(5,42):
        for l in range(2,n//2+1):
            for k in range(2,l+1):
                alpha=n-k-l;beta=l-k;A=alpha+beta
                if A==0:continue
                d=np.array([.5+(beta*beta-alpha*alpha)/(2*(A+2*j)*(A+2*j+2)) for j in range(k)])
                e=np.array([(j*(j+alpha)*(j+beta)*(j+A))**.5/((A+2*j)*((A+2*j)**2-1)**.5) for j in range(1,k)])
                p=eigh_tridiagonal(d,e,eigvals_only=True)
                assert min(p)>0 and max(p)<1
                q=p/(1-p)
                # Compare entire generating polynomial coefficients relative to constant.
                P=np.array([1.])
                for x in q:P=np.convolve(P,[1.,x])
                exact=np.array(coeffs(n,k,l),dtype=float)/comb(n-l,k)
                assert np.max(np.abs(P-exact)/np.maximum(1,exact))<1e-8
                a,b=k/n,l/n
                edge=a+b-2*a*b+2*(a*(1-a)*b*(1-b))**.5
                bound=edge+0.5*((1-(A/n)**2)*(1-((alpha-beta)/n)**2))**.5*((1-1/(A+2)**2)**-.5-1)
                assert max(p)<=bound+1e-12
                c+=1
    print('Jacobi full polynomial and spectral bounds',c,'PASS')

if __name__=='__main__':
    check_finite()
    root=mp.findroot(lambda a:h0(a)-mp.log(2)/2,(mp.mpf('.4'),mp.mpf('.45')))
    print('critical density',mp.nstr(root,24))
    print('density crossover: n,k,tau,relative residual on sum scale')
    for n in [200,400,800,1600,3200]:
        for tau0 in [-4,0,4]:
            a=mp.findroot(lambda a:n*(h0(a)-mp.log(2)/2)+3*mp.log(n)-tau0,(root,min(mp.mpf('.499'),root+mp.mpf('.05'))))
            k=int(mp.nint(a*n))
            if k>=n/2:continue
            a=mp.mpf(k)/n;tau=n*(h0(a)-mp.log(2)/2)+3*mp.log(n)
            X=mpf(exactT(n,k,k));B=boundary(n,k,k);L=saddle(n,k);scale=abs(B)+mp.power(2,mp.mpf(n)/2)/mp.sqrt(n)
            print(n,k,mp.nstr(tau,7),mp.nstr((X-B-L)/scale,8))
    print('fixed density / unequal checks: n,k,l,relerr boundary')
    for n,k,l in [(100,10,20),(200,20,40),(400,40,80),(800,80,160),(1600,160,320),(200,30,30),(800,120,120),(1600,240,240),(400,160,160),(800,320,320),(1600,640,640),(3200,1280,1280),(400,176,176),(800,352,352)]:
        X=mpf(exactT(n,k,l));B=boundary(n,k,l)
        print(n,k,l,mp.nstr((X-B)/B,10))
