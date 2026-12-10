"""Independent cross-check of Agent112 cubic proof, exact integers/rationals.
Direct homogeneous binomial expansion rather than the original shifted Horner transform.
"""
import sympy as sp
from math import comb
from functools import lru_cache
z=sp.symbols('z'); R=sp.Rational
B,C,A,K=1+3*z,1+z,1+5*z+2*z*z,1+6*z+3*z*z
r=C/B; u=C/A; Lt=sp.cancel(1+z*r*r); Ld=sp.cancel(1+z*u)
p=sp.cancel(z*r*r/Lt); p0=sp.cancel(z*r/(1+z*(r+2)))
g=sp.cancel(1-z*(u-r*r)**2/(4*r*r*Lt*Ld)); X=sp.cancel(B**4*Lt**6*g**6/K**3)
rr=[1,1,sp.cancel(B/C**2),sp.cancel(B**2/C**3)]

@lru_cache(maxsize=256)
def matrix(n,d,a,b):
    # Column j is the coefficient vector of d^(n-j)(a+b*t)^j(1+t)^(n-j).
    cols=[]
    for j in range(n+1):
        c=[0]*(n+1)
        for k in range(j+1):
            v=comb(j,k)*a**(j-k)*b**k*d**(n-j)
            if v:
                for l in range(n-j+1): c[k+l]+=v*comb(n-j,l)
        cols.append(c)
    return tuple(tuple(col[i] for col in cols) for i in range(n+1))
def coeff(f):
    P,Q=map(lambda x:sp.Poly(x,z),sp.fraction(sp.cancel(f)))
    n=max(P.degree(),Q.degree()); pp=tuple(int(P.nth(j)) for j in range(n+1)); qq=tuple(int(Q.nth(j)) for j in range(n+1))
    assert all(P.nth(j)==pp[j] and Q.nth(j)==qq[j] for j in range(n+1))
    if qq[0]<0: pp=tuple(-v for v in pp);qq=tuple(-v for v in qq)
    return pp,qq,n
def interval(pp,qq,n,d,a,b):
    M=matrix(n,d,a,b)
    P=[sum(x*y for x,y in zip(row,pp)) for row in M]; Q=[sum(x*y for x,y in zip(row,qq)) for row in M]
    assert min(Q)>0
    return P,Q
for s in range(4):
    correction=0
    for k in range(s+1):
        f=sp.cancel(sum(comb(3-s,j)*p**j*(1-p)**(3-s-j)*rr[k+j] for j in range(4-s)))
        correction+=comb(s,k)*p0**k*(1-p0)**(s-k)*2*(f-1)/(f+1)
    f=sp.cancel((1-1/X)/4+correction)
    for expr,d,a,b in ([(f,1,0,1)] if s==0 else [(f,5,0,3),(f+s*R(7,5000),5,3,5)]):
        pp,qq,n=coeff(expr);P,Q=interval(pp,qq,n,d,a,b);assert min(P)>=0
        print('triangle',s,d,a,b,'degree',n,'pass',flush=True)
ht=sp.cancel(1+2*z*sp.diff(r,z)/r);hd=sp.cancel(1+z*sp.diff(u,z)/u)
L=1/(1+2*z);U=1/(1+z*L);L=1/(1+2*z*U);U=1/(1+2*z*L);L=sp.cancel(1/(1+2*z*U))
U=(r+u/r)/2;U=(U+u/U)/2;lower=sp.cancel(u/U)
for t in range(4):
    for j in range(t+1):
        b=t-j;S=(3-t)*L+j*r+b*lower
        f=sp.cancel((S+j*r*ht+b*lower*hd)/(2*(1+z*S))-j*ht*r*r/(2*Lt)-b*hd*u/(2*Ld)-sp.diff(K,z)/(4*K))
        pp,qq,n=coeff(f);P,Q=interval(pp,qq,n,5,0,3);assert min(P)>=0
        val=0; ends=[]
        for i in range(100):
            P,Q=interval(pp,qq,n,100,i,i+1)
            val+=min(10**9*x//y for x,y in zip(P,Q))
            if i>=59:ends.append(val)
        threshold=j*7*10**11//5000
        assert min(ends)>=threshold
        print('singleton',t,j,'degree',n,'min',min(ends),'threshold',threshold,flush=True)
print('all pass')
