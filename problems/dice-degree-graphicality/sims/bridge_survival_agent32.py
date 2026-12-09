"""Non-certified numerical diagnostics for the critical-window distribution."""
import numpy as np
from scipy.integrate import quad
from scipy.special import erf, gamma
from math import sqrt,pi,exp

def tail_scaled(lam, eps=1e-9):
    """exp(3*lam**2/2)*(1-F(lam)); lam>0."""
    def integrand(u):
        t=np.exp(-u); h=-np.expm1(-u)
        den=4-3*t
        if t==0 or h==0:return 0.
        v0=2*lam*h/den
        sig=np.sqrt(t*h/den)
        e=6*lam*lam*h*h/(t*den)
        if e>745:return 0.
        lo=max(-v0/sig,-12.)
        def g(y):
            v=max(0.,v0+sig*y)
            return v*np.exp(-y*y/2)*erf(np.sqrt(6*lam*v/t))
        val=quad(g,lo,12,epsabs=eps*.1,epsrel=eps,limit=100)[0]
        return sqrt(3)/pi/np.sqrt(t*den)*np.exp(-e)*val
    pts=sorted(set([0.,.01,.1,1.,2.,5.,max(5.,-2*np.log(lam)+8)]))
    if lam>1:
        pts=sorted(set(pts+[.01/lam,.1/lam,1/lam,5/lam]))
    return sum(quad(integrand,a,b,epsabs=eps*.1,epsrel=eps,limit=100)[0]
               for a,b in zip(pts,pts[1:]))

def trial(n,m,reps,rng):
    k=np.arange(1,n+1)
    left=n-k
    goods=slack=0
    for _ in range(reps):
        d=np.sort(rng.integers(1,m+1,n))
        cs=np.r_[0,np.cumsum(d)]
        j=np.minimum(left,np.searchsorted(d,k,side="right"))
        S=k*(k-1)+cs[j]+k*(left-j)-cs[n]+cs[left]
        passed=S.min()>=0
        slack+=passed
        goods+=passed and cs[n]%2==0
    return slack/reps,goods/reps

if __name__=="__main__":
    print("small-gap coefficient",2**.75*sqrt(3)*gamma(.75)/pi)
    for l in [.0001,.001,.01,.05,.1,.25,.5,1,2,3,5,10,20]:
        s=tail_scaled(l)
        F=1-exp(-1.5*l*l)*s
        print(l,F,F/sqrt(l),s*l*sqrt(6*pi))
    rng=np.random.default_rng(20261203)
    for n in [400,1600,6400,25600]:
        for l in [.25,.5,1]:
            m=n-round(l*np.sqrt(n))
            print(n,m,l,trial(n,m,1000,rng))
