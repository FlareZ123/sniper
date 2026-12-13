#!/usr/bin/env python3
"""Exact rational ratio-map construction; symbolic finite checks and floating root regression.

Proof of all-m statement is in the manuscript. SymPy for exact polynomial
arithmetic, NumPy for optional numerical regression.
"""
from math import comb
import sympy as sp

r=sp.Symbol('r')

def ratio_map(m, a=sp.Rational(1,2)):
    assert m>=3 and 0<a<1
    D=r**(m-1)-r
    A=sp.cancel((r-r**m)/D)
    B=sp.cancel((r-1)/D)
    C=sp.cancel((r**m-r**(m-1))/D)
    E=sp.cancel((1-r**(m-1))/D)
    assert sp.cancel(A+C+1)==sp.cancel(B+E+1)==0
    assert sp.cancel(B*E/(A*C)-r**(-m))==0
    p=sp.cancel((a*a-A*E-B*C)/(A*C))
    q=r**(-m)
    # W1+W2=p, W1*W2=q. Trace of (A W+B)^m/W^(m-1).
    # Reciprocals have sum p/q and product 1/q.
    power=[sp.Integer(2),sp.cancel(p/q)]
    for j in range(2,m):
        power.append(sp.cancel((p/q)*power[-1]-power[-2]/q))
    F=A**m*p+2*m*A**(m-1)*B
    for j in range(1,m):
        F=sp.cancel(F+comb(m,m-1-j)*A**(m-1-j)*B**(j+1)*power[j])
    return sp.cancel(F/a**m)

def exact_check(m):
    a=sp.Rational(1,2)
    F=ratio_map(m,a)
    num,den=sp.fraction(F)
    # Rigorously check reduced pole polynomial, including infinity order.
    expected=r**(m-1)*sum(r**j for j in range(m-1))**(m-1)
    assert sp.cancel(den/expected).is_Rational
    assert sp.degree(num,r)-sp.degree(den,r)==m-1
    assert sp.degree(num,r)==m*(m-1)
    assert sp.cancel(F-F.subs(r,1/r))==0
    # Select explicit rational c avoiding complex critical values of F.
    der=sp.Poly(sp.diff(num,r)*den-num*sp.diff(den,r),r)
    for j in range(1,2*m*(m-1)+2):
        c=sp.Rational(j,m*(m-1)+1)-1
        if sp.gcd(der,sp.Poly(num-c*den,r)).degree()==0:
            break
    else: raise AssertionError('no regular rational midpoint')
    u,v=c-sp.Rational(1,2),c+sp.Rational(1,2)
    hn=(num-u*den)**2
    hd=hn+(num-v*den)**2
    assert sp.gcd(sp.Poly(hn,r),sp.Poly(hd,r)).degree()==0
    assert max(sp.degree(hn,r),sp.degree(hd,r))==2*m*(m-1)
    print('m',m,'F degree',sp.degree(num,r),'pole orders',m-1,'c',c,'f degree',2*m*(m-1),flush=True)
    return F,c

def numerical_check(m,F):
    import numpy as np
    # Evaluate using high-precision symbolic numbers, not unstable expanded float coefficients.
    # Samples on unit circle, all m roots must be on unit circle.
    count=0
    for phi in [.071,.319,.533,.821,1.271]:
        s=np.exp(1j*phi)
        coef=np.zeros(m+1,complex);coef[0]=coef[-1]=1;coef[1]=s/2;coef[-2]=1/(2*s)
        roots=np.roots(coef)
        assert max(abs(abs(w)-1) for w in roots)<1e-10
        # Rather than evaluate expanded ratio polynomial near poles, use W,U,V identities
        # and root traces at high precision via mpmath roots with explicit high precision.
        import mpmath as mp
        mp.mp.dps=75
        s=mp.e**(1j*mp.mpf(str(phi)))
        coeff=[mp.mpc(0)]*(m+1);coeff[0]=coeff[-1]=1;coeff[1]=s/2;coeff[-2]=1/(2*s)
        zz=mp.polyroots(coeff,maxsteps=200,error=False)
        evalF=sp.lambdify(r,F,'mpmath')
        target=s**m+s**(-m)
        for i in range(m):
            for j in range(m):
                if i==j:continue
                ratio=zz[i]/zz[j]
                assert abs(evalF(ratio)-target)<mp.mpf('1e-30'),(m,phi,i,j)
                count+=1
        for beta in [1,2,3,m,m*(m-1),1000,12345]:
            phases=sorted(float(mp.arg(z)/(2*mp.pi)*beta%1) for z in zz)
            gaps=[phases[i+1]-phases[i] for i in range(m-1)]+[1+phases[0]-phases[-1]]
            assert min(gaps)<=1/m+1e-12
    print(' numerical ratio identities',count,'PASS',flush=True)

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('--max-m',type=int,default=7);ap.add_argument('--numeric',action='store_true')
    args=ap.parse_args()
    for m in range(3,args.max_m+1):
        F,c=exact_check(m)
        if args.numeric:numerical_check(m,F)
