"""Floating-point diagnostics for exact fractional Hardy/null identities.
Not proof, and not an estimate of uniform constants near degeneracies.
"""
import itertools
import numpy as np
from scipy.integrate import quad
from scipy.special import kv, gamma

# Fourier convention exp(-i v xi), positive xi.
def ft_atom(N,W,xi):
    z=W*xi
    return 2*np.sqrt(np.pi)/gamma(N)*(xi/(2*W))**(N-.5)*kv(N-.5,z)

err=0.; cases=0
for N,a,w,xi in itertools.product([1.13,1.4,1.9,2.2,3.8],[-2.,0.,1.5],[.4,1.7],[.3,1.8]):
    nu=N-1
    W=np.hypot(w,a)
    # Change variables s = y**(1/nu) to remove singularity at s=0.
    def integrand(y):
        s=y**(1/nu)
        return np.exp(-s*xi)*ft_atom(N,np.hypot(w,a-s),xi)/gamma(nu+1)
    actual=quad(integrand,0,np.inf,epsabs=1e-10,epsrel=1e-9,limit=300)[0]
    exact=np.pi*2**(-nu)/gamma(N)*(W-a)**(-nu)/W*np.exp(-W*xi)
    e=abs(actual-exact)/max(abs(exact),1e-30)
    err=max(e,err); cases+=1
    assert e < 1e-6,(N,a,w,xi,actual,exact,e)
print('line partial Fourier identity:',cases,'cases; max relative error',err)

# Circular transform: numerical Fourier projection / beta integration.
err=0.; cases=0
angles=np.linspace(0,2*np.pi,2048,endpoint=False)
for N,b,w,r in itertools.product([1.13,1.7,2.2,3.8],[.3,1.4],[.4,1.7],[.3,1.2,3.]):
    nu=N-1; A2=w*w+b*b; Delta=np.sqrt((A2-r*r)**2+4*r*r*w*w)
    C=(A2+r*r+Delta)/2; lam=r*b/C; P=(A2-r*r+Delta)/2
    for k in [0,1,2,4]:
        # y=(1-u)^nu removes the beta weight.
        def integrand(y):
            u=1-y**(1/nu)
            ru=np.sqrt(u)*r
            f=(A2+ru*ru-2*ru*b*np.cos(angles))**(-N)
            return u**(k/2)*np.mean(f*np.cos(k*angles))
        actual=quad(integrand,0,1,epsabs=1e-10,epsrel=1e-9,limit=300)[0]
        exact=P**(-nu)*lam**k/Delta
        e=abs(actual-exact)/max(abs(exact),1e-30)
        err=max(e,err); cases+=1
        assert e < 1e-5,(N,b,w,r,k,actual,exact,e)
print('circle positive angular modes:',cases,'cases; max relative error',err)
