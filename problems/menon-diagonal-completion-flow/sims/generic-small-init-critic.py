"""Diagnostic only for the Critic small-initialization theorem.
Run with Python, SciPy and NumPy. Uses signed singular-angle coordinates,
log singular values and time d tau/dt=s^p. No numerical proof is claimed.
"""
import numpy as np
from scipy.integrate import solve_ivp

def run(G,N,eps):
    p=1-2/N
    d=np.sign(np.linalg.det(G))
    x,y=(G[0,0]+G[1,1])/2,(G[0,0]-G[1,1])/2
    z,w=(G[0,1]+G[1,0])/2,(G[1,0]-G[0,1])/2
    r,q=np.hypot(x,w),np.hypot(y,z)
    s,t=r+q,r-q
    pred=(abs(t)**(-p)-d*s**(-p))**(-1/p)
    def unpack(Y):
        s,b=np.exp(Y[:2]); h=b/s; t=d*b
        r,q=(s+t)/2,(s-t)/2
        phi,psi=Y[2:]
        x,y=r*np.cos(phi),q*np.cos(psi)
        return s,b,h,r,q,phi,psi,x,y
    def rhs(_,Y):
        s,b,h,r,q,phi,psi,x,y=unpack(Y)
        a=sum(h**(2*j/N) for j in range(N))
        c=(1-x)*np.cos(phi); v=q*np.cos(psi)**2
        return [N*(c-v),d*N*h**p*(c+v),-s*a/r*(1-x)*np.sin(phi),s*a*np.cos(psi)*np.sin(psi)]
    def done(_,Y):
        *_,x,y=unpack(Y)
        return (x-1)**2+y*y-1e-18
    done.terminal=True; done.direction=-1
    Y=[np.log(eps*s),np.log(eps*abs(t)),np.arctan2(w,x),np.arctan2(z,y)]
    sol=solve_ivp(rhs,[0,1000],Y,events=done,rtol=2e-10,atol=2e-12,method='DOP853')
    if not len(sol.t_events[0]): raise RuntimeError(sol.message)
    s,b,h,r,q,phi,psi,x,y=unpack(sol.y[:,-1]); Z=np.array([[x+y,q*np.sin(psi)-r*np.sin(phi)],[q*np.sin(psi)+r*np.sin(phi),x-y]])
    return b/eps/pred, np.max(np.abs(Z-np.array([[1,np.sign(z)],[np.sign(z),1]]))), pred

if __name__ == "__main__":
    rng=np.random.default_rng(20261204)
    Gs=[]
    for d in (-1,1):
        for xsign in (-1,1):
            while True:
                G=rng.normal(size=(2,2))
                if np.sign(np.linalg.det(G))==d and np.sign(np.trace(G))==xsign and abs(G[1,0]-G[0,1])>.3 and abs(G[0,1]+G[1,0])>.3:
                    Gs.append(G); break
    for N in (3,5,8):
        for eps in (1e-3,1e-6,1e-9):
            results=[run(G,N,eps) for G in Gs]
            print(f'N={N} eps={eps:.0e}: max relative coefficient error={max(abs(a-1) for a,b,c in results):.6g}; max endpoint error={max(b for a,b,c in results):.6g}')
