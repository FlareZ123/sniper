#!/usr/bin/env python3
"""Numerical (not proof) circle diagnostics for smooth-density sensitivity."""
import numpy as np
from scipy.special import gammaln

def calc(m, a, b, N=8192):
    th=np.arange(N)*np.pi/N
    f=np.exp(a*np.cos(2*th)+b*np.cos(4*th));f/=f.mean()
    coeff=np.fft.rfft(f)/N
    h=np.arange(1,min(m,40)+1)
    ratio=np.exp(gammaln(m+1)-gammaln(m-h+1)+gammaln(m+1)-gammaln(m+h+1))
    c=2*coeff[h].real*ratio
    k=2*h
    def evalp(x):
        x=x[:,None]*k
        co=np.cos(x); si=np.sin(x)
        return 1+co@c,-si@(c*k),-co@(c*k*k)
    v=th.copy()
    for _ in range(10):
        q,dq,ddq=evalp(v)
        g=dq/q;hess=ddq/q-g*g
        der=-2*m*np.tan(v-th)-g
        v-=der/(-2*m/np.cos(v-th)**2-hess)
    q,_,_=evalp(v)
    return np.mean(f*np.exp(2*m*np.log(np.cos(v-th)))/q)

if __name__=='__main__':
    for a,b in [(0.7,0.3),(1.2,0.)]:
        expected=3*b*b if b else 3*a**4/16
        power=2 if b else 4
        print(f'a={a} b={b} expected m^{power} deficit={expected:.12g}')
        for m in [10,20,40,80,160,320]:
            v=calc(m,a,b)
            print(m,repr(v),(1-v)*m**power)
