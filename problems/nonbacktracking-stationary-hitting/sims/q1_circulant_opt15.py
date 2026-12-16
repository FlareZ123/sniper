# Numerical motivation only, not a proof or exhaustive graph census.
# Python 3, numpy, scipy; no random global state beyond seed.
import numpy as np
import scipy.optimize as so
import itertools, random

def calc(n, ss):
    arr=1-np.cos(2*np.pi*np.arange(1,n)[:,None]*np.array(ss)[None,:]/n)
    def f(y):
        eig=arr@y
        if np.min(eig)<=0:return (1e20,np.zeros(len(y)))
        return (-np.sum(np.log(eig)), -arr.T@(1/eig))
    res=so.minimize(f,np.ones(len(ss))/len(ss),jac=True,
        bounds=[(0,1)]*len(ss),
        constraints=[{'type':'eq','fun':lambda y:y.sum()-1,'jac':lambda y:np.ones_like(y)}],
        method='SLSQP',options={'ftol':1e-12,'maxiter':300})
    if np.min(arr@res.x)<=1e-12 or np.min(res.x)<1e-7:return None
    grads=arr.T@(1/(arr@res.x))
    if np.max(grads)-np.min(grads)>1e-4:return None
    vals=[(n/d*sum(y for y,s in zip(res.x,ss) if s%d),d)
          for d in range(2,n) if n%d==0]
    if not vals:return None
    val,d=min(vals)
    if val<.99999:
        print('COUNTEREXAMPLE candidate',n,ss,res.x,val,d,flush=True)
    return val

random.seed(1712)
best=(float('inf'),None)
count=0
for n in range(4,61):
    if not any(n%d==0 for d in range(2,n)):continue
    rng=range(1,n//2+1)
    configs=list(itertools.combinations(rng,2))
    for k in range(3,min(7,len(rng))+1):
        if n<=16:configs+=list(itertools.combinations(rng,k))
        else:configs+=[tuple(sorted(random.sample(list(rng),k))) for _ in range(50)]
    for ss in configs:
        if np.gcd.reduce([n,*ss])!=1:continue
        v=calc(n,ss)
        if v is not None:
            count+=1
            if v<best[0]:best=v,(n,ss);print('best',best,'count',count,flush=True)
    if n%10==0:print('at',n,count,flush=True)
print('done',count,best)
