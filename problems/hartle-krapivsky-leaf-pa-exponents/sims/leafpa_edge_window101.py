"""Deterministic Fourier inversion of limiting S, for diagnostic comparisons."""
import numpy as np
from scipy.optimize import brentq
from scipy.special import gamma
from scipy.integrate import trapezoid
A = brentq(lambda a: a**3-2*a*a-5*a+2,3,4)
C = (A+1)/2
N=2**17; L=64
x=np.arange(N)*L/N
v=2*np.pi*np.fft.fftfreq(N,d=L/N)
phi=np.ones(N,dtype=complex)
w=C*np.sqrt(-1j*v[1:]); phi[1:]=np.exp(A*(np.log(w)+np.log(2)-w-np.log1p(-np.exp(-2*w))))
f=np.fft.fft(phi).real/L
for lower in [.06,.12,.20]:
    use=(x>=lower)&(x<=35)
    t=x[use]; dens=f[use]
    print('cutoff',lower,'mass',trapezoid(dens,t))
    for k in [-3,-1,0,1,3]:
        I=.5*trapezoid(dens*t**((A-1)/2)*np.exp(-k/np.sqrt(t)),t)
        print(f'k={k:+d} I={I:.12f}')
print('I0 exact', .5*C**(A-1)*gamma(A/2)/np.sqrt(np.pi))
