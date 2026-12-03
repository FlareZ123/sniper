# Exact polynomial determinants for q=101/100, rho=-87/100.
from math import comb
from fractions import Fraction
from sympy import ZZ
from sympy.polys.rings import ring
from sympy.polys.matrices import DomainMatrix
R,z=ring('z', ZZ)
# Common positive scaling for every entry, hence determinant sign preserved.
D=100**210
H=[R.zero,R(D)]
for n in range(2,16):
    p=R.one
    for j in range(1,n):
        p*=100**n*z+101**n-87*101**j*100**(n-j-1)
    H.append(p*(D//100**(n*(n-1))))
def det(k):
    a=[[H[1+i+j] for j in range(k)] for i in range(k)]
    m=DomainMatrix(a,(k,k),R.to_domain())
    return m.det()
def coeff_shift(p,a):
    d=p.degree()
    return [sum(int(v)*comb(j[0],k)*a**(j[0]-k) for j,v in p.items() if j[0]>=k) for k in range(d+1)]
def neg_interval(p,a,b):
    d=p.degree();c=coeff_shift(p,a)
    if b is None:
        return all(x<=0 for x in c) and c[0]<0
    c=[x*(b-a)**k for k,x in enumerate(c)]
    return all(sum(Fraction(c[k]*comb(j,k),comb(d,k)) for k in range(j+1))<0 for j in range(d+1))
for k,a,b in [(4,60,None),(5,26,60),(6,16,26),(7,11,16),(8,8,11)]:
    p=det(k)
    ok=neg_interval(p,a,b)
    print(k,a,b,p.degree(),ok,flush=True)
    assert ok
print('PASS: all z>=8 excluded')
