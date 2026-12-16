"""Independent scaled saddle and its first two derivatives.
Run leafpa_first_window101 15000 | python leafpa_first_window101.py 15000.
"""
import numpy as np
import sys
from scipy.optimize import brentq
G=(1+np.sqrt(5))/2

def Q(h):
    if abs(h+1)<1e-5:
        d=h+1
        return 3*d-.6*d*d+12/175*d**3,3-1.2*d+36/175*d*d,-1.2+72/175*d
    if h>-1:
        v=brentq(lambda x:-x/np.tan(x)-h,1e-8,np.pi-1e-8,xtol=1e-13)
        q=v*v
    else:
        v=brentq(lambda x:-x/np.tanh(x)-h,1e-8,abs(h)+1,xtol=1e-13)
        q=-v*v
    D=q+h+h*h
    qp=2*q/D
    qpp=2*(qp*(h+h*h)-q*(1+2*h))/(D*D)
    return q,qp,qpp

def quantities(u,k):
    h=k*u/2
    q,qp,qpp=Q(h)
    return q/u**2,qp/u,qpp,(h*qp-2*q)/u**3,(h*h*qpp-4*h*qp+6*q)/u**4,(h*qpp-qp)/u**2

def prediction(k,b):
    u=brentq(lambda u:G+quantities(u,k)[3],.1,10)
    q,qe,qee,qu,quu,que=quantities(u,k)
    x=k*k/4+q; rate=G*u+x
    D=qe*np.sqrt(x)
    amp=G*D*np.sqrt(2*np.pi/quu)*np.exp(x*(k+qe)-k*(2/np.sqrt(5)-.5)*u)
    logmass=np.log(amp)-.5*np.log(b)-b**(1/3)*rate
    print(f'{k:+.1f} u={u:.8f} x={x:.8f} logmass={logmass:.8f} leaf-mean={qe:.8f} leaf-var={-qee+que*que/quu:.8f}',end='')
    return logmass,qe,-qee+que*que/quu

b=int(sys.argv[1]) if len(sys.argv)>1 else 6000
for line in sys.stdin:
    k,a,logmass,m,v=map(float,line.split())
    p,pm,pv=prediction(k,b)
    print(f' mass ratio={np.exp(logmass-p):.6f} mean ratio={m/pm:.6f} var ratio={v/pv:.6f}')
