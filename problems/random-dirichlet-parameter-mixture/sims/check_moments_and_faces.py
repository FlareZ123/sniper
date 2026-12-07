"""Independent numerical diagnostics for the moment formula and face law; requires SciPy."""
import math
from functools import lru_cache
from itertools import product
import numpy as np
from scipy.special import poch, beta, gamma, hyp2f1, gammaln, rgamma
from scipy.integrate import quad

@lru_cache(None)
def stir(n,m):
    if n==0: return int(m==0)
    if m<0 or m>n: return 0
    return stir(n-1,m-1)+(n-1)*stir(n-1,m)

def moment(a,b,n):
    N=sum(n); A=sum(a)
    if N==0: return 1.
    B=max(b); j=int(np.argmin(b)); res=0.
    for m in product(*(range(i+1) for i in n)):
        w=np.prod([stir(ni,mi)*bi**mi*poch(ai,mi) for ni,mi,bi,ai in zip(n,m,b,a)])/poch(A,sum(m))
        if not w: continue
        alpha=np.array(a)+m
        r=sum((-1)**h*math.comb(N-1,h)/(B+h)*hyp2f1(1,alpha[j],sum(alpha),(B-b[j])/(B+h)) for h in range(N))/math.factorial(N-1)
        res+=w*r
    return res

def direct(a,b,n):
    def cond(u):
        z=[b[0]*u,b[1]*(1-u)]
        return np.prod([poch(zi,ni) for zi,ni in zip(z,n)])/poch(sum(z),sum(n))/beta(*a)
    return quad(cond,0,1,weight='alg',wvar=(a[0]-1,a[1]-1),epsabs=1e-12)[0]

def scaled_density(a,b,t):
    # x f(x) t^(a1+1), evaluated after z=b1*t*u substitution.
    def integrand(z):
        u=z/(b[0]*t)
        if not 0<u<1: return 0.
        v=1-u
        logx2=np.log1p(-np.exp(-t))
        return z**a[0]*np.exp(-z)*v**(a[1]-1)*np.exp(gammaln(b[0]*u+b[1]*v))*rgamma(1+b[0]*u)*rgamma(b[1]*v)*np.exp((b[1]*v-1)*logx2)
    return quad(integrand,0,min(b[0]*t,100),epsabs=1e-10)[0]/(beta(*a)*b[0]**a[0])

def main():
    rng=np.random.default_rng(62); err=0
    for _ in range(120):
        a=tuple(rng.uniform(.15,5,2)); b=tuple(rng.uniform(.1,10,2)); n=tuple(rng.integers(0,7,2))
        x,y=moment(a,b,n),direct(a,b,n)
        err=max(err,abs(x-y)/(abs(y)+1e-300))
    assert err<1e-6
    print("120 unequal-concentration moment quadratures; max relative error",err)
    for a,b in [((.2,.3),(2,5)),((1.,1.),(1.,1.)),((3.7,.45),(.4,2.4))]:
        c=gamma(sum(a))/gamma(a[1])*a[0]/b[0]**a[0]
        ratios=[scaled_density(a,b,t)/c for t in (50,200,1000,5000)]
        assert abs(ratios[-1]-1)<.01
        print(a,b,ratios)
if __name__=="__main__": main()
