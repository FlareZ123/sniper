#!/usr/bin/env python3
"""Independent exact cube-zero census and high-precision saddle diagnostic.
Requires Python 3 and mpmath. No enumeration of arbitrary tables.
"""
from fractions import Fraction
from mpmath import mp

mp.dps = 50
f = lambda t: t*t*mp.log(t) if t else mp.mpf(0)
B = lambda x: (f(1+x)-f(2*x)+2*f(x)+f(1-x))/4
Bp = lambda x: ((1+x)*mp.log(1+x)-(1-x)*mp.log(1-x))/2-x*mp.log(x)-2*x*mp.log(2)
x = mp.findroot(Bp, (mp.mpf('.6'),mp.mpf('.7')))
kap = mp.log(4*x/mp.sqrt(1-x*x))
L = x*mp.log(2)/2
d = (-kap+mp.log(2))/2
mu = d/kap
C = mp.diff(mp.zeta,-1)/2-mp.log(2)/4-mp.log(x*(1-x*x)/2)/24
print("x B kappa L d mu C linear:", *(str(y) for y in (x,B(x),kap,L,d,mu,C,L-2*B(x))))

def P(g,p):
    z=Fraction(1)
    for i in range(1,g+1):
        for j in range(i,g+1):
            z*=Fraction(i+j+p-1,i+j-1)
    assert z.denominator==1
    return z.numerator

prev=0
for N in range(14):
    S=sum(P(g,N-g) for g in range(N+1))
    print("chain size",N+2,"b",S-prev)
    if N==13:
        assert S-prev==2031721063
    prev=S

# Sum log Gamma rather than use a Barnes G evaluator.
maxN=2000
F=[mp.mpf(0)]*(2*maxN+1)
for i in range(1,len(F)):
    F[i]=F[i-1]+mp.loggamma(i)

def logP(g,p):
    N=g+p
    rect=F[2*g+p]+2*F[g]+F[p]-F[2*g]-2*F[N]
    diag=(mp.loggamma(g+(mp.mpf(p)+1)/2)+mp.loggamma(mp.mpf('.5'))
          -mp.loggamma((mp.mpf(p)+1)/2)-mp.loggamma(g+mp.mpf('.5')))
    return (rect+diag)/2

def logS(N):
    a=[logP(g,N-g) for g in range(N+1)]
    m=max(a)
    return m+mp.log(sum(mp.exp(t-m) for t in a))

def approx(N):
    center=N*x+mu
    q=int(mp.floor(center))
    theta=sum(mp.exp(-kap*(j-center)**2/2) for j in range(q-20,q+21))
    return B(x)*N*N+L*N-mp.log(N)/24+C+d*d/(2*kap)+mp.log(theta)

for N in (20,50,100,200,500,1000,2000):
    error=logS(N)-approx(N)
    print("N",N,"log-error",float(error),"N*error",float(N*error))
