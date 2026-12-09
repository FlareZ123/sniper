#!/usr/bin/env python3
"""Numerical diagnostics only: exhaustive independent subsets, parity and p-duality."""
import numpy as np
from scipy.optimize import minimize

def constant(n,p,S):
    if not S: return 0.0
    d=np.diff([0,*S,n])
    def fun(y):
        g=np.diff(np.r_[0,y,0]); en=np.sum(np.abs(g)**p/d**(p-1)); z=np.sum(np.abs(y)**p)
        dg=p*np.sign(g)*np.abs(g)**(p-1)/d**(p-1)
        de=dg[:-1]-dg[1:]; dz=p*np.sign(y)*np.abs(y)**(p-1)
        return en/z,(de*z-en*dz)/z**2
    y=np.sin(np.pi*np.asarray(S)/n)
    r=minimize(fun,y,jac=True,method='BFGS',options={'gtol':1e-10,'maxiter':500})
    return (2/r.fun)**(1/p)

def parity(n,r):return list(range(1 if r else 2,n,2))

def independent(n):
    for mask in range(1,1<<(n-1)):
        if mask&(mask<<1):continue
        yield [i for i in range(1,n) if mask>>(i-1)&1]

if __name__=='__main__':
    cases=0; dual=0
    for n in range(2,13):
        for p in (1.25,1.5,2.,3.,5.):
            c=max(constant(n,p,parity(n,r)) for r in (0,1))
            for S in independent(n):
                assert constant(n,p,S)<=c+1e-7,(n,p,S)
                cases+=1
            if n%2==0:
                for r in (0,1):
                    if not parity(n,r):continue
                    r2=(1-r-n//2)%2
                    assert abs(constant(n,p,parity(n,r))-constant(n,p/(p-1),parity(n,r2)))<1e-7,(n,p,r)
                    dual+=1
    print(f'{cases} independent-set comparisons; {dual} conjugate-exponent checks PASS (numerical)')
