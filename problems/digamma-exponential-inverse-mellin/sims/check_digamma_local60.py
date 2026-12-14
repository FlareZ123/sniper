import math
from fractions import Fraction
import mpmath as mp

# Exact rational check via the recurrence for T_m(2x-1).
N=40
polys=[[1],[-1,2]]
for m in range(1,N):
    p=polys[-1]; q=polys[-2]; r=[0]*(m+2)
    for i,c in enumerate(p): r[i]-=2*c; r[i+1]+=4*c
    for i,c in enumerate(q): r[i]-=c
    polys.append(r)
mu=[Fraction(math.comb(2*n,n),4**n) for n in range(2*N+1)]
for n in range(N+1):
    for m in range(N+1):
        value=sum(c*mu[n+j] for j,c in enumerate(polys[m]))
        expected=Fraction(math.comb(2*n,n-m),4**n) if n>=m else 0
        assert value==expected, (n,m,value,expected)
print('Chebyshev moments:',(N+1)**2,'exact rational identities passed')

mp.mp.dps=75
for p0,t0 in [('0.2','0.001'),('0.2','0.1'),('0.5','1.0'),('1','2.0'),('2.5','0.7'),('4','1.7')]:
    p,t=mp.mpf(p0),mp.mpf(t0)
    K=180
    d=[mp.mpf(0)]*(K+1); d[1]=mp.mpf('0.5')
    for k in range(2,K+1,2): d[k]=mp.bernoulli(k)/k
    c=[mp.mpf(1)]
    for n in range(1,K+1): c.append(p/n*sum(k*d[k]*c[n-k] for k in range(1,n+1)))
    value=t**(p-1)*mp.fsum(c[k]*t**k/mp.gamma(p+k) for k in range(K+1))
    ref=mp.invertlaplace(lambda s:mp.exp(-p*mp.digamma(s)),t,method='dehoog')
    err=abs(value/ref-1)
    print('p,t:',p0,t0,'relative discrepancy:',mp.nstr(err,5))
    assert err<mp.mpf('1e-50')
