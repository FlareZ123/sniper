#!/usr/bin/env python3
"""Numerical diagnostics for new hard/soft edge and defect-one theorems.
Not a premise of the analytic proofs. SciPy/NumPy required.
"""
from math import pi, sqrt, sin, tan, atan, log
import numpy as np
from scipy.special import eval_jacobi, jn_zeros, ai_zeros
from scipy.optimize import brentq

def vs(a,c,n,t):
    r=np.arange(1,n+1,dtype=float); M=r*max(a,c);N=r*min(a,c)
    return t*np.exp((M-N)*np.log1p(-t)/2)*eval_jacobi(N-1,1,M-N,1-2*t)/N

def ws(a,c,n,t):
    r=np.arange(1,n+1,dtype=float); M=a*r-2;N=c*r+1
    out=np.zeros(n);ok=M>0;D=np.minimum(M[ok],N[ok]);B=np.abs(M[ok]-N[ok])
    out[ok]=M[ok]*t*np.exp(B*np.log1p(-t)/2)*eval_jacobi(D-1,1,B,1-2*t)/D
    return out

def expcoeff(v):
    n=len(v);b=np.zeros(n+1);b[0]=1;rv=np.arange(1,n+1)*v
    for k in range(1,n+1):b[k]=-np.dot(rv[:k],b[k-1::-1])/k
    return b

def T(a,c,n,t):return -expcoeff(vs(a,c,n,t))[-1]
def J(a,c,n,t):return np.dot(ws(a,c,n,t),expcoeff(vs(a,c,n,t))[-2::-1])

def sample(M,N,j):
    P=M+N;k=abs(M-N)/P;eta=4*M*N/P**2
    target=(j+2/3)*pi/P
    th=brentq(lambda th:th-k*atan(k*tan(th))-target,0,pi/2,xtol=1e-14)
    return eta*sin(th)**2

def check_defect():
    num=0;worst=1e100;at=None
    for a,c in [(2,1),(2,3),(3,2),(3,4),(4,3),(5,2),(2,5),(5,4),(4,5),(7,3),(3,7),(1,3)]:
        for n in (5,10,20,40,80):
            M,N=n*a-2,n*c+1
            for j in range(1,min(M,N)):
                t=sample(M,N,j);v=ws(a,c,n,t)[-1];z=J(a,c,n,t)
                if not(np.isfinite(v) and np.isfinite(z)):raise ArithmeticError((a,c,n,j,t,v,z))
                ratio=z/v
                if ratio<worst:worst=ratio;at=(a,c,n,j,t)
                assert (-1)**j*v>0 and (-1)**j*z>0,(a,c,n,j,t,v,z)
                num+=1
    print('defect-one numerical phase sample signs:',num,'min ratio',worst,'at',at)

def check_edges():
    j1=jn_zeros(1,1)[0];ai1=ai_zeros(1)[0][0]
    for a,c in [(1,1),(3,2),(4,1),(5,3)]:
        xi=j1*j1/(4*a*c);eta=4*a*c/(a+c)**2
        for n in (16,32,64,128):
            hard=brentq(lambda u:T(a,c,n,u/n**2),0.7*xi,1.3*xi,xtol=1e-13)
            pred=xi*(1-1/(a*c*n));harderr=n*n*(hard-pred)
            if a==c:print((a,c,n),'hard n² residual',harderr);continue
            b=(a-c)**2/4;G=b*(1+b/(a*c));xs=-log(1-eta);alpha=G**(1/3)
            def ff(y):return T(a,c,n,-np.expm1(-(xs+y/(alpha*n**(2/3)))))
            soft=brentq(ff,ai1-0.8,ai1+0.8,xtol=1e-11)
            print((a,c,n),'hard n² residual',harderr,'soft scaled zero',soft,'Ai residual',soft-ai1)

if __name__=='__main__':check_edges();check_defect()
