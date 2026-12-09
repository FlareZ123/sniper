from itertools import product
from collections import Counter
from math import comb,log
import mpmath as mp

# Direct enumeration of information words versus the closed formula.
for a in [1,2,3,5]:
    for r in range(1,9):
        got=Counter(a*sum(u)+2*(sum(u)%2) for u in product((0,1),repeat=r))
        expected=Counter()
        for j in range(r+1):
            expected[a*j]+=comb(r,j)*(1+(-1)**j)//2
            expected[a*j+2]+=comb(r,j)*(1-(-1)**j)//2
        assert got==+expected,(a,r,got,expected)
print('32 exact weight-enumerator checks')

# Exact rational signs, not floating cancellations.
def sign(p,q,a,r):
    A=p**a-q**a; B=p**a+q**a
    z=A**r*(p*p+q*q)-B**r*(p*p-q*q)
    return (z>0)-(z<0)
for p in [12,15,20,25,30,40]:
    for a in range(3,14,2):
        u=p/10; c=-log((u*u-1)/(u*u+1))/2
        r=max(2,2*round(c*u**a/2))
        if sign(p-1,10,a,r)<0<sign(p+1,10,a,r):
            print('exact real bracket',p-1,p+1,10,'a,r',a,r);break
    else: raise AssertionError(p)

# Numerical corroboration, not proof: stable local logarithmic equation.
mp.mp.dps=350
for z0 in ['0.1','-0.25','0.8','1.2','-2','3','0.2+0.3j','-0.3+0.8j','2+2j','-3+0.5j']:
    z=mp.mpc(complex(z0))
    sigma=1 if abs(z)<1 else -1
    s=z**sigma
    K=lambda t:mp.log(-(1-t*t)/(1+t*t))
    K0=K(z)
    errs=[]
    for a in [31,63,127]:
        r=int(2*mp.nint(abs(s)**(-a)/2))
        w0=mp.log(K0/(2*r*s**a))
        def E(w):
            t=z*mp.exp(sigma*w/a)
            v=s**a*mp.exp(w)
            # Continue K locally rather than use a discontinuous principal log.
            k=K0+mp.log((-(1-t*t)/(1+t*t))/(-(1-z*z)/(1+z*z)))
            return 2*r*mp.atanh(v)-k
        w=mp.findroot(E,(w0,w0+mp.mpf('.01')),tol=mp.mpf('1e-100'))
        assert abs(E(w))<mp.mpf('1e-95')
        t=z*mp.exp(sigma*w/a)
        errs.append(float(abs(t-z)))
    print('complex target',z0,'errors',errs)
