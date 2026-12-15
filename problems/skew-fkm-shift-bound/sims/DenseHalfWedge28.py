"""Exact dense-half wedge certificate, m>=1000, 2/5<=r/m<=1/2."""
import sympy as S
from fractions import Fraction as Q
from math import comb, factorial, prod
z=Q(21,43)
logupper=2*sum(z**(2*i+1)/Q(2*i+1) for i in range(8))+2*z**17/(17*(1-z*z))
assert logupper-Q(5,11)+Q(4,1000)<Q(31,50)
assert Q(2,3)+Q(2,81)+Q(2,1215)-Q(2,1000)-Q(500,1999)>Q(11,25)
assert Q(999,1000)+Q(11,25)>Q(7,5)
assert Q(999,1000)*Q(22,15)**2>Q(19,10)
assert Q(999,1000)*2>Q(19,10)
assert Q(999,1000)*Q(11,4)>Q(7,5)
assert Q(999**2,1000*1999)>Q(49,100)
C=Q(999,1000)**2*Q(22,15)**24
B=Q(999,1000)*Q(49,100)*Q(22,15)**23/24**2
assert 1/(1/C+1/B)>Q(7,10)
assert Q(22,15)>Q(25,24)**2
def lower(j):
    return sum(comb(2,i)*Q(999,1000)**i*prod(Q(22,25)-Q(h,500) for h in range(j-i))/factorial(j-i) for i in range(min(2,j)+1))
def upper(j):
    return sum(Q(31,50)**(j-i)/factorial(j-i) for i in range(min(1,j)+1))
for k in range(24):
    assert lower(k+1)>Q(19,10)*upper(k),(k,1)
    assert lower(k+2)>Q(7,10)*upper(k),(k,2)
assert 81**2*1000**10<2**999 and Q(1001,1000)**10<2
print("Rational root comparisons PASS")
m,r,w,x,y=S.symbols('m r w x y'); A=3*m-2*r-1
u=m*m-2*m*r+4*m+r*r-3*r+3
v=3*m*m-m*r+5*m-r*r+2
p=m*m-2*m*r+3*m+r*r-4*r+3
q=2*m*m-2*m*r+4*m-r*r+1
qb=u*A*A+v*A*(w-1)+2*m*(m+1)*(w-1)**2
qd=p*A*A+q*A*(w-1)+m*(m+1)*(w-1)**2
beta=2*m*m/((2*m-r)*(2*m-r+1)*(2*m-r+2))
gamma=(m+1)*beta**2/4
eps=m**3/((3*m-2*r)*(3*m-2*r+1)*(3*m-2*r+2)*(3*m-2*r+3))
ell=(2*m-2*r+3)*A+(2*m+r)*(w-1)
f=S.Poly(A*A*(A-m+m*w),w)
g=S.Poly(-beta*A*(A+1-w)*qb,w)
D=S.Poly(gamma*A*(A+1-w)**2*ell**2,w)
I=S.Poly(-eps*(A+1-w)*(A+2-2*w)*(A+3-3*w)*qd,w)
c1=S.Rational(7,5);c2=S.Rational(7,10);c3=S.Rational(19,10)
g0,g1,g2,g3=[g.nth(i) for i in range(4)]
d0,d1,d2,d3,d4=[D.nth(i) for i in range(5)]
i0,i1,i2,i3,i4,i5=[I.nth(i) for i in range(6)]
C0=-g0-i0/(c1*A); J=S.Rational(1,20)*m*A**3
exprs={'-g0':-g0,'-g1':-g1,'g2':g2,'g3':g3,'d0':d0,'d1':d1,'-d2':-d2,'-d3':-d3,'d4':d4,'-i0':-i0,'i1':i1,'-i3':-i3,'i5':i5,'C0':C0,'C0 upper':m*A**4-C0,'wF reserve':f.nth(1)-C0/(c2*A*A)+g1/(c3*A)-J/(c3*A)-S.Rational(1,20)*m*A*A,'quadratic':g2+(d2+J)/(c1*A)-S.Rational(1,200)*m*A*A,'cubic':g3+(d3+i3)/(c1*A)-S.Rational(1,10)*m*A,'quartic':d4+i4-S.Rational(1,100)*m*A,'quartic no debt':d4-S.Rational(1,100)*m*A,'quadratic with I debt':g2+(d2+i2+J)/(c1*A)-S.Rational(1,200)*m*A*A,'d2+J negative':-d2-J}
assert len(exprs)==22
M=S.Poly(1000+x,x,y); U=S.Poly(4+5*y,x,y); V=S.Poly(10*(1+y),x,y)
def subpoly(expr):
    pp=S.Poly(expr,m,r);dm=pp.degree(m);dr=pp.degree(r)
    ppow=[M**i for i in range(dm+dr+1)]
    qpow=[U**i*V**(dr-i) for i in range(dr+1)]
    return sum((c*ppow[i+j]*qpow[j] for (i,j),c in pp.terms()), S.Poly(0,x,y))
def check(nn,dd,name):
    if dd.coeff_monomial(1)<0: nn=-nn;dd=-dd
    assert all(c>=0 for c in nn.coeffs()) and all(c>=0 for c in dd.coeffs()),name
    assert nn.coeff_monomial(1)>0 and dd.coeff_monomial(1)>0,name
for name,z in exprs.items():
    num,den=S.fraction(S.cancel(z))
    check(subpoly(num),subpoly(den),name)
    check(S.Poly(num.subs({m:1000+x,r:(1000+x)/2}),x,y),S.Poly(den.subs({m:1000+x,r:(1000+x)/2}),x,y),(name,"boundary"))
    print(name,"PASS",flush=True)
print("All 44 dense-half chart certificates PASS")
