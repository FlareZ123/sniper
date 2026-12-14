"""Direct two-column Schur-Weyl coefficient formula for Haar U(d)."""
from math import comb
from functools import lru_cache
import sympy as sp
from spectral_interpolation import mono, tensor, exact_poly, x

def C(n,k):return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def schur_coeff(d,k,l,j):
    # coefficient of z^l in (1-z)^j sum_q binom(k-2j+1,2q+1) z^q
    zc=sum((-1)**i*C(j,i)*C(k-2*j+1,2*(l-i)+1) for i in range(min(l,j)+1))
    f=C(k,j)-C(k,j-1)
    dim=C(d,k-j)*C(d,j)-C(d,k-j+1)*C(d,j-1)
    return sp.Rational(C(d-k+l,l)*f*zc,C(k,l)*C(k-l,l)*dim)

def elementary(b):
    e=[1]+[0]*len(b)
    for t in b:
        for k in range(len(b),0,-1):e[k]+=t*e[k-1]
    return e

def unitary_poly(a,b):
    d=len(a); assert len(b)==d
    ma=mono(a); eb=elementary(b)
    e=lambda k:eb[k] if 0<=k<=d else 0
    cs=[]
    for k in range(d+1):
        c=sum(ma[k][l]*schur_coeff(d,k,l,j)*(e(k-j)*e(j)-e(k-j+1)*e(j-1)) for l in range(k//2+1) for j in range(k//2+1))
        cs.append((-1)**k*c)
    return sp.Poly.from_list(cs,x,domain=sp.QQ)

if __name__=='__main__':
    import random
    r=random.Random(135);n=0
    for d in range(2,11):
        for _ in range(20):
            a=[r.randrange(-5,6) for i in range(d)];b=[r.randrange(-5,6) for i in range(d)]
            p=unitary_poly(a,b);q=exact_poly(a,b,'U');assert p==q,(d,a,b,p,q)
            n+=1
        print(d,'exact matches',n,flush=True)
