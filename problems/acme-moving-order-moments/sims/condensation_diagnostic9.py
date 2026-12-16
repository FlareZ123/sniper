# Exact finite coefficient convolution, evaluated in floating point.
# Requires NumPy/SciPy. This is a diagnostic, not a certified proof.
import math
import numpy as np
from scipy.special import gammaln

A = math.pi**2 / 12
c0 = (1 - 0.5772156649015329 - math.log(2)) / 2

def coefficient(n, eta, k0=1):
    m = np.arange(n+1, dtype=float)
    lr = gammaln(2*m+1)-gammaln(m+1)-m*math.log(2)
    ld = gammaln(2*m+1)-2*gammaln(m+1)-m*math.log(4)
    f = np.zeros(n+1)
    f[0] = 1
    for k in range(k0,n+1):
        M = n//k
        w = np.exp(ld[:M+1]+eta*(lr[:M+1]+m[:M+1]*math.log(k)))
        g = f.copy()
        for j in range(1,M+1):
            v = k*j
            g[v:] += w[j]*f[:-v]
        f = g
    return f[n]

if __name__ == "__main__":
    for n in [250,1000,4000]:
        t = math.sqrt(A/n)
        L = math.log(1/t)
        for K in [1,2]:
            h = coefficient(n,0,K)
            for lam in [-.5,.2,.4]+([.7] if K==2 else []):
                real = coefficient(n,lam*t/L,K)/h
                pred = t**(-lam/2)*math.exp(.5*(gammaln(K-lam)-gammaln(K))+c0*lam)
                print(n,K,lam,real/pred,flush=True)
