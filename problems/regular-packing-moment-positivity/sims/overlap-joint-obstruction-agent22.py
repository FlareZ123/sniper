"""Symbolic verification of the all-gap common-affine obstruction.
Requires SymPy. All signs for h>=2 are proved analytically in the manuscript.
"""
import sympy as s
h,n,t=s.symbols('h n t')
C=h-1
A=lambda j:1+s.Rational(j+1)/h
R=lambda a,k:s.prod(a+i for i in range(k))
P={}
P[0,0]=P[1,0]=P[2,0]=s.S(1)
P[0,1]=-(h+1)*R(n+A(0),1)+h*(h-1)/(2*h-1)*R(n+A(0),2)
P[1,1]=-2*(h+1)*R(n+A(1),1)+h*(h-1)/(2*h-1)*R(n+A(1),2)
cs=[0,-(h-1)*(h+1)*(2*h+1)/(2*h),(5*h*h+h-1)/2,-h*(h-1)*(14*h*h-9*h-2)/(2*(2*h-1)*(3*h-2)),h*h*(h-1)**2/(2*(2*h-1)**2)]
P[0,2]=sum(cs[k]*R(n+A(0),k) for k in range(1,5))
for j,q in [(0,1),(1,1),(0,2)]:
    lhs=(n+A(j)-1)*P[j,q]-(n+A(j)+s.Rational(q)/h-1)*P[j,q].subs(n,n-1)
    rhs=sum((n+A(j)+s.Rational(q-r)/h-1)*s.prod(n-j-q+r-i for i in range(r))/s.factorial(r)*R(C,r)*P[j,q-r].subs(n,n-1) for r in range(1,q+1))
    assert s.cancel(lhs-rhs)==0,(j,q)
d1=-P[0,1].subs(n,0)
u0=P[0,2].subs(n,0);u1=d1*P[1,1].subs(n,0);u2=-u0-u1
assert s.cancel(u1+4*(h+1)**2*(h+2)/(2*h-1)**2)==0
assert s.cancel(u2-3*(h+1)*(2*h**3+13*h**2+4*h-8)/(2*(2*h-1)**2*(3*h-2)))==0
der=s.diff(P[0,2],n).subs(n,0)+d1*s.diff(P[1,1],n).subs(n,0)
D=-(2*h**5-6*h**4-8*h**3+15*h**2+8*h-4)/(2*(2*h-1)**2*(3*h-2))
assert s.cancel(der-D)==0
assert s.cancel(u1+2*u2+(h+1)*(3*h**2-4*h-8)/((2*h-1)*(3*h-2)))==0
assert [s.cancel(x.subs(h,2)) for x in (der,u1,u2)]==[s.Rational(1,3),-16,s.Rational(17,2)]
assert [s.cancel(x.subs(h,3)) for x in (der,u1+2*u2)]==[s.Rational(61,350),-s.Rational(4,5)]
assert s.Poly((2*h**5-6*h**4-8*h**3+15*h**2+8*h-4).subs(h,t+4),t).all_coeffs()==[2,34,216,623,768,268]
assert s.Rational(61,350)-s.Rational(4,5)*s.Rational(13,50)<0
assert 2*(s.Rational(1,3)+s.Rational(1,81))>s.Rational(11,16)
print('PASS symbolic all-parameter spectral identities, constants, derivative and endpoint signs')
