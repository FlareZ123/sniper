"""Exact endpoint and mixed Fourier coefficient checks; requires SymPy."""
import sympy as s
t,k,l,j,A4,d,e,g,D,E,G=s.symbols('t k l j A4 d e g D E G', real=True)
# D,E,G denote independent conjugates when used in coefficient formulas.
a=1+t**2/2+A4*t**4/24
A=[s.diff(a,t,2),s.diff(a,t)/t,a-t*s.diff(a,t)]
detA=s.expand(s.prod(A))
def B(k,l,b):
    return s.Matrix([[s.diff(b,t,2),s.I*k*(s.diff(b,t)/t-b/t**2),s.I*l*s.diff(b,t)],
        [s.I*k*(s.diff(b,t)/t-b/t**2),s.diff(b,t)/t-k*k*b/t**2,-k*l*b/t],
        [s.I*l*s.diff(b,t),-k*l*b/t,(1-l*l)*b-t*s.diff(b,t)]])
def high(k,l,e): # B(k,l,t^k(1+e*t^2))/t^(k-2), k symbolic
    return s.Matrix([[k*(k-1)+(k+2)*(k+1)*e*t*t,s.I*k*(k-1+(k+1)*e*t*t),s.I*l*(k+(k+2)*e*t*t)*t],
        [s.I*k*(k-1+(k+1)*e*t*t),k-k*k+(k+2-k*k)*e*t*t,-k*l*(1+e*t*t)*t],
        [s.I*l*(k+(k+2)*e*t*t)*t,-k*l*(1+e*t*t)*t,(1-l*l-k+(1-l*l-k-2)*e*t*t)*t*t]])
def raw(B,C): # 2 det(A) times the polarized sigma_2
    return s.expand(sum(A[z]*(B[x,x]*C[y,y]+B[y,y]*C[x,x]-2*B[x,y]*C[x,y])
        for x,y,z in [(0,1,2),(0,2,1),(1,2,0)]))
def check(x,y=0):
    assert s.expand(x-y)==0, s.factor(x-y)
def coeff(P,n):
    return s.expand(P).coeff(t,n)
m=s.symbols('m')
check((m-k*k)*m*(m-1)+k*k*(m-1)**2,(m-1)*(m*m-k*k))
low=B(1,j,t*(1+d*t*t+g*t**4))
lowbar=B(-1,-j,t*(1+D*t*t+G*t**4))
check(coeff(raw(high(k,l,e),lowbar),1),-4*k*(2*(k-1)*D+l*j))
# For the conjugate of the same high mode, keep the radial exponent k.
check(coeff(raw(high(k,l,e),s.conjugate(high(k,l,e)).subs(e,E)),0),-4*k*k*(k-1)**2)
check(coeff(raw(low,low),2),s.Rational(2,3)*(-A4*j*j+48*d*d-12*d*j*j))
herm=raw(low,lowbar).subs({D:d,G:g})
check(coeff(herm,0)/2,-2*j*j)
check((coeff(herm,2)-coeff(herm,0)*coeff(detA,2))/2,8*d*d-16*j*j*d+s.Rational(2,3)*A4*j*j-j*j)
# Complementary degree-(2,1) and degree-(1,+/-2) modes.
hi=B(2,1,t*t*(1+e*t*t)); hib=B(-2,-1,t*t*(1+E*t*t))
hiherm=raw(hi,hib).subs(E,e)
check(coeff(hiherm,0)/2,-8)
check((coeff(hiherm,2)-coeff(hiherm,0)*coeff(detA,2))/2,s.Rational(16,3)*A4-48*e-8)
for j0,ss,dd in [(2,-88*e-16*g,-72*e-48*G-24),(-2,-8*e-16*g-32,-24*e-48*G+24)]:
    d0=-s.Rational(j0,2); a40=3*(4-4*d0)
    sub={j:j0,d:d0,D:d0,A4:a40}
    check(coeff(raw(hi,low),3).subs(sub),ss)
    check(coeff(raw(hi,lowbar),3).subs(sub),dd)
print('Exact Fourier/axis identities PASS')
