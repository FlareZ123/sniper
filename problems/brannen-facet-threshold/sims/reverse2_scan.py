# Nonrigorous codimension-two search. Verify candidates by exact density_and_spread.
import numpy as np
from scipy.optimize import differential_evolution
from itertools import combinations
from functools import lru_cache

@lru_cache(None)
def inds(m):
    return np.array(list(combinations(range(m),2))),np.array(list(combinations(range(m),3)))
def det(a,b):return a[...,0]*b[...,1]-a[...,1]*b[...,0]
def density_grad(t):
    t=np.asarray(t,dtype=float);m=len(t);pairs,_=inds(m)
    a,b=t[pairs[:,0]],t[pairs[:,1]]
    de=det(a,b);u=np.array([1.,np.sqrt(2.)])
    mask=(np.abs(de)>1e-14)&(det(u,b)*de>0)&(det(a,u)*de>0)
    if not np.any(mask):return 0.,np.zeros(2)
    a,b,de,pp=a[mask],b[mask],de[mask],pairs[mask]
    q=np.stack([b[:,1]-a[:,1],a[:,0]-b[:,0]],axis=1)/de[:,None]
    den=1-q@t.T
    den[np.arange(len(pp)),pp[:,0]]=1;den[np.arange(len(pp)),pp[:,1]]=1
    if np.min(np.abs(den))<1e-10:return np.nan,np.zeros(2)
    coef=1/np.prod(den,axis=1)/np.abs(de)
    return np.sum(coef),-coef@q
def spread(t):
    _,tri=inds(len(t));return np.sum(np.abs(det(t[tri[:,1]]-t[tri[:,0]],t[tri[:,2]]-t[tri[:,0]])))
def geom_ratio(t,symmetric=False):
    A,g=density_grad(t)
    if not np.isfinite(A) or A<=0:return np.nan
    if symmetric:return A*spread(t)/(len(t)-2)
    w=1+t@g/A
    if np.min(w)<=1e-8:return np.nan
    return A*np.prod(w)*spread(t/w[:,None])/(len(t)-2)
def sym(x,m):
    v=np.r_[[[1.,0.],[0.,1.]],np.reshape(x,(-1,2))]
    return np.r_[v,-v,[[0.,0.]] if m%2 else np.empty((0,2))]
if __name__=='__main__':
    for n in (7,8,9):
        m=n+3;d=2*(m//2-2)
        def fun(x):
            r=geom_ratio(sym(x,m),True)
            if not np.isfinite(r) or r<0 or r>3:return 1e4
            return -r
        r=differential_evolution(fun,[(-1,1)]*d,seed=7,popsize=12,maxiter=150,tol=1e-9,polish=False)
        print('n',n,'ratio',-r.fun,'small',r.x.reshape(-1,2),flush=True)
    n=8;m=n+3
    for scale in (.05,.2,.6):
        def fun(x):
            t=np.r_[[[1.,0.],[0.,1.]],np.reshape(x[:4],(-1,2)),np.reshape(x[4:],(-1,2))]
            r=geom_ratio(t)
            if not np.isfinite(r) or r<0 or r>1.1:return 1e4
            return -r
        bounds=[(-1.5,-.5),(-.2,.2),(-.2,.2),(-1.5,-.5)]+[(-scale,scale)]*(2*(m-4))
        r=differential_evolution(fun,bounds,seed=7,popsize=7,maxiter=150,tol=1e-9,polish=False)
        print('n',n,'scale',scale,'ratio',-r.fun,'knots',r.x.reshape(-1,2),flush=True)
