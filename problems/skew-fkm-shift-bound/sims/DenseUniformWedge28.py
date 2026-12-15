"""Exact uniform wedge certificate. No finite sampling or floating point."""
import sympy as S
from fractions import Fraction as Qf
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
c1=S.Rational(8,5); c2=S.Rational(4,5)
g0,g1,g2,g3=[g.nth(i) for i in range(4)]
d0,d1,d2,d3,d4=[D.nth(i) for i in range(5)]
i0,i1,i2,i3,i4,i5=[I.nth(i) for i in range(6)]
C0=-g0-i0/(c1*A)
exprs={'-g0':-g0,'-g1':-g1,'g2':g2,'g3':g3,'d0':d0,'d1':d1,'-d2':-d2,'-d3':-d3,'d4':d4,'-i0':-i0,'i1':i1,'-i3':-i3,'i5':i5,'C0':C0,'C0 upper':m*A**4-C0,'wF reserve':f.nth(1)-C0/(c2*A*A)+g1/(c1*A)-S.Rational(1,10)*m*A*A,'quadratic':g2+d2/(c1*A)-S.Rational(1,25)*m*A*A,'cubic':g3+(d3+i3)/(c1*A)-S.Rational(1,4)*m*A,'quartic':d4+i4-S.Rational(1,25)*m*A,'quartic no debt':d4-S.Rational(1,25)*m*A,'quadratic with I debt':g2+(d2+i2)/(c1*A)-S.Rational(1,25)*m*A*A}
P=S.Poly(1000+5*x+y,x,y); Q=S.Poly(400+2*x,x,y)
M=S.Poly(1000+y,x,y); U=S.Poly(2+400*x,x,y); V=S.Poly(1+x,x,y)
def subpoly(expr, region):
    pp=S.Poly(expr,m,r); dm=pp.degree(m);dr=pp.degree(r)
    if region==0:
        ppow=[P**i for i in range(dm+1)];qpow=[Q**i for i in range(dr+1)]
    else:
        ppow=[M**i for i in range(dm+1)];qpow=[U**i*V**(dr-i) for i in range(dr+1)]
    return sum((c*ppow[i]*qpow[j] for (i,j),c in pp.terms()), S.Poly(0,x,y))
for name,z in exprs.items():
    num,den=S.fraction(S.cancel(z))
    for region in [0,1]:
        nn=subpoly(num,region);dd=subpoly(den,region)
        if dd.coeff_monomial(1)<0:nn=-nn;dd=-dd
        assert all(c>=0 for c in nn.coeffs()) and all(c>=0 for c in dd.coeffs()),(name,region)
        assert nn.coeff_monomial(1)>0 and dd.coeff_monomial(1)>0,(name,region)
        print(name,region,"PASS",flush=True)
assert 1+Qf(6,7)+Qf(18,343)-Qf(1,400)-Qf(601,2199)>Qf(49,30)
assert ((Qf(49,30)**2-1-Qf(15,4000))/2-Qf(3*13*5,4*2199))>Qf(4,5)
assert Qf(9,10)*(1-Qf(1000,2199))*Qf(599,1000)*Qf(81,25)>Qf(4,5)
assert 81**2*1000**10<3**1000 and Qf(1001,1000)**10<3
assert 3**1000>9000*1000**9 and Qf(1001,1000)**9<3
print("Uniform wedge: all 42 chart certificates and rational reserves PASS.")
