#!/usr/bin/env python3
"""Numerical (not proof) comparison of the two-term critical quotient expansion.
Requires NumPy and SciPy. The cross-rho inverse-shift inequalities are checked
exactly with Fraction; the rest is a floating diagnostic only.
"""
import math
import cmath
from fractions import Fraction as Q
import numpy as np
from scipy.signal import lfilter
from scipy.special import loggamma, digamma

def exact_example():
    p,r,R,Z=Q(1,2),Q(3,4),Q(1,2),Q(1,500)
    A,B,d=R,r*p**2,-2
    c,D,E=A-Z,max(B,Z),Z/(1-max(r,R)*p)
    J=abs(r-R)*p/((1-p)*(1-max(r,R)*p))
    H=(A-B)*p/(1-p)
    x,y=E/c,Z/c
    first=(A-B)/(1-p)-abs(d)*Z-J*E
    second=(D/c)**2+abs(d)*y*y+J*(x/(1-x)**2-x)+(H/c)*(1/(1-y)**2-1)
    assert max(D,E,Z)<c and first>Q(3,5) and second<Q(3,20)
    print("Exact inverse-shift inequalities PASS",first,second,flush=True)

def coefficient_diagnostic(p,h,N=20000):
    assert h>=2 and 2*p**(h-1)<1
    ell=-math.log(p)
    a=math.pi/ell
    K=2*math.exp(2*sum(math.log1p(p**j)-math.log1p(-p**j) for j in range(1,1000)))
    # Set common positive normalization C=1.
    A=.5/math.prod(2-2*p**j for j in range(1,h))
    Km=.5/math.prod(2*p**j for j in range(1,h))
    Cprime=h+.5+(p**(1-h)+1)/(2*(1-p))+math.log(2*p**h)/ell
    coeff=np.zeros(N+1)
    coeff[::2]=1.
    for j in range(h,20000):
        t=2*p**j
        if t<1e-16:
            break
        b=1-t
        coeff=lfilter([b,1],[1,b],coeff)
    for j in range(1,h):
        coeff=lfilter([1],[1,1-2*p**j],coeff)
    def eval_terms(n):
        v=math.log(2*p**h*n)
        phi=der=ups=0j
        for k in range(100):
            w=(2*k+1)*a
            if math.pi*w>700:
                break
            lam=-1j*w
            amp=(-1j*math.pi*K/(ell*math.sinh(math.pi*w)))*cmath.exp(lam*v-loggamma(1+lam))
            phi+=amp
            der+=lam*amp
            ups+=amp*(-lam*lam/2-lam*digamma(1-lam)/ell)
        phi,der,ups=2*phi.real,2*der.real,2*ups.real
        lead=A+(-1)**n*Km*phi
        two=A+(-1)**n*Km*(phi+((math.log(n)/ell+Cprime)*der+ups)/n)
        return abs(coeff[n]-lead)/Km,abs(coeff[n]-two)/Km
    n1,n2=10001,N
    e1=eval_terms(n1); e2=eval_terms(n2)
    assert max(e1[1],e2[1])<max(e1[0],e2[0])
    print(f"p={p}, h={h}, normalized error (leading,two-term) n={n1}: {e1}, n={n2}: {e2}",flush=True)

if __name__=="__main__":
    exact_example()
    for p,h in [(0.45,2),(0.5,3),(0.65,4),(0.8,8),(0.2,2),(0.35,2)]:
        coefficient_diagnostic(p,h)
    print("All numerical asymptotic diagnostics PASS (not certificates)")
