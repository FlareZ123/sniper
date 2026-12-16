# Nonrigorous exploration; exact proof and certificate are separate.
import numpy as np
from scipy.interpolate import BSpline
from scipy.optimize import differential_evolution
def ratio(ts):
    ts=np.sort(np.asarray(ts,dtype=float))
    n=len(ts)-2
    if ts[0]>=0 or ts[-1]<=0:return 0.
    A=BSpline.basis_element(ts, extrapolate=False)(0)/(ts[-1]-ts[0])
    D=np.sum(np.triu(np.abs(ts[:,None]-ts[None,:]),1))
    return A*D/(n+1)
if __name__=='__main__':
    for n in range(4,13):
        m=n+2;k=m//2
        def objective(x):
            a=10**np.r_[x,0.]
            return -ratio(np.r_[-a,a,[0] if m%2 else []])
        r=differential_evolution(objective,[(-4,0)]*(k-1),seed=7,popsize=12,maxiter=200,tol=1e-10)
        print(n,-r.fun,np.sort(10**np.r_[r.x,0.]),flush=True)
