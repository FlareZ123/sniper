"""Exploratory floating-point evidence only. Reproduce with numpy, scipy.
Run OPENBLAS_NUM_THREADS=1 python purepair-tail-search.py.
The exact pure-pair resultant criterion does NOT depend on these tests.
"""
import numpy as np
from scipy.linalg import eigh_tridiagonal
from random import Random

def coeff(e,delta,C,eta):
    n=np.arange(e+1,dtype=float); w=n-delta; L=delta+2*C-1
    beta=eta/2*(-1+delta*L/(w[:-1]*(w[:-1]+1)))
    j=n[1:e]; z=j-delta
    u=((z*z-delta*delta)*(z*z-L*L)*(z*z+eta*eta))/(4*z*z*(4*z*z-1))
    return beta,u

def signs(d,e,delta,C,eta):
    beta,u=coeff(e,delta,C,eta)
    xs=eigh_tridiagonal(beta[:d],np.sqrt(u[:d-1]),eigvals_only=True)
    a=np.ones(d); b=xs-beta[d+1]
    for j in range(d+2,e):
        c=(xs-beta[j])*b-u[j-1]*a
        scale=np.maximum(1,np.maximum(np.abs(c),np.abs(b)))
        a,b=b/scale,c/scale
    return xs,b

def root_evaluations():
    rng=Random(105)
    cases=0;bad=[];minabs=1.
    for d in range(1,21):
      for gap in range(3,20,2):
        e=d+gap;j0=(d+e+1)/2
        for k in range(250):
            v=rng.uniform(-.499,.499)
            if abs(v)<.0001:continue
            delta=j0+v; C=.5001+10**rng.uniform(-4,4); eta=(1 if rng.random()<.5 else -1)*10**rng.uniform(-4,5)
            xs,b=signs(d,e,delta,C,eta); cases+=len(xs); minabs=min(minabs,float(np.min(np.abs(b))))
            if np.any(b<=0):
                bad.append((d,e,delta,C,eta,xs[np.argmin(b)],min(b))); print('BAD',bad[-1],flush=True); break
        if bad: break
      if bad:break
    print('root evaluations',cases,'bad',len(bad),'min abs',minabs)

def tail_eigenvalues():
    rng=Random(15305)
    cases=0;bad=0;small=10
    for d in range(1,15):
      for gap in range(3,30,2):
        e=d+gap;j0=(d+e+1)/2
        for k in range(120):
            v=rng.uniform(-.499,.499)
            if abs(v)<.0001:continue
            delta=j0+v; C=.5001+10**rng.uniform(-4,4); eta=(1 if rng.random()<.5 else -1)*10**rng.uniform(-4,5)
            beta,u=coeff(e,delta,C,eta)
            B=beta[d+1:e]; U=u[d+1:e-1].astype(complex)
            J=np.diag(B.astype(complex))+np.diag(np.sqrt(U),1)+np.diag(np.sqrt(U),-1)
            roots=np.linalg.eigvals(J); m=float(np.min(np.abs(roots.imag))); scale=max(1,np.linalg.norm(J,ord=np.inf)); small=min(small,m/scale); cases+=1
            if m/scale<1e-10:
                bad+=1
                print('NEAR REAL',d,gap,delta,C,eta,roots[np.argmin(np.abs(roots.imag))],m/scale,flush=True)
                if bad>=5:break
        if bad>=5:break
      if bad>=5:break
    print('tail matrices',cases,'bad',bad,'min scaled imaginary',small)

if __name__=='__main__':
    root_evaluations()
    tail_eigenvalues()
