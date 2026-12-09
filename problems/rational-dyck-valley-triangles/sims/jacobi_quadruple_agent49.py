"""Exact scalar guards and all finite exceptional gcd-four top rows."""
from fractions import Fraction as F
from math import comb,gcd
import sympy as sp
z,a=sp.symbols('z a')
def P(a,c):
    return sum(sp.Rational(comb(a-1,j)*comb(c-1,j),j+1)*z**j for j in range(min(a,c)))
def H(p1,p2,p3,p4):
    return p4+z*(p1*p3+p2**2/2)+z**2*p1**2*p2/2+z**3*p1**4/24
pilo,pihi=F(31,10),F(22,7)
assert F(9,80)*pihi+F(80,99)/pilo < F(5,8)
assert F(5,8)+F(40,99)/pilo**2 < F(11,16)
assert F(31,32)-F(31,32)**3/6 > F(4,5)
assert 11*pilo/32>1
assert F(275,144)**4 < 33*F(16,25)**2
assert F(5,27)/pilo**2<F(1,50)
assert F(9,50)>F(1,6)
assert 3*pilo/8>1
assert F(55,18)**4*F(25,16)<4*2*33
assert F(3,4)+F(8,9)/pilo<F(53,50)
x=F(53,100)
assert 1+x+x*x/2+x**3/6+(x**4/24)/(1-x/5)<F(7,4)
assert F(67,40)+F(40,81)/pilo**2<F(11,6)
assert F(23,16)>F(7,6)
assert F(6,8)*F(16,9)*F(77,24)**3*F(5,2)<24*33
Ps=[sum(sp.prod(r*a-1-i for i in range(j))*sp.binomial(r-1,j)*z**j/(sp.factorial(j)*(j+1)) for j in range(r)) for r in range(1,5)]
assert sp.expand(H(*Ps)-(1+6*a*z+2*a*(4*a-1)*z**2+a*(2*a-1)*(4*a-1)*z**3/3))==0
assert sp.factor(sp.discriminant(H(*Ps),z))==a**2*(2*a+1)**2*(4*a-1)*(4*a+3)
cases=[]
for c in range(2,6):
    for a in range(c,32//c+1):
        if gcd(a,c)!=1:continue
        p=sp.Poly(H(*(P(r*a,r*c) for r in range(1,5))),z)
        assert p.degree()==4*c-1
        assert p.count_roots(-sp.oo,0)==p.degree()
        assert sp.gcd(p,p.diff()).degree()==0
        cases.append((a,c,p.degree()))
assert len(cases)==15 and max(d for a,c,d in cases)==19
print('PASS scalar guards; finite exceptions:',len(cases),'max degree',max(d for a,c,d in cases),cases)
