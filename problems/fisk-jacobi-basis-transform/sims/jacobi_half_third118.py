"""Exact arithmetic certificate for the r=2 half-integer Jacobi theorem."""
from fractions import Fraction as F
from math import comb, factorial
import sympy as S

def poly_value(p,x):
    y=F(0)
    for a in reversed(p): y=y*x+a
    return y

def hypergeo(m):
    c=F(1); p=[F(0)]*3
    for n in range(m+1):
        p.append(c/64)
        c=-c*F(2*n+7,2)/((n+1)**2*(n+6))
    return p

def bernstein(p,l,r):
    d=len(p)-1
    power=[sum(p[j]*comb(j,k)*l**(j-k)*(r-l)**k for j in range(k,d+1)) for k in range(d+1)]
    return [sum(power[k]*F(comb(i,k),comb(d,k)) for k in range(i+1)) for i in range(d+1)]

# Absolute successive series ratio at z<=16, n>=16, is less than one.
n=S.symbols('n')
assert min(S.Poly(((n+1)**2*(n+6)-16*(n+S.Rational(7,2))).subs(n,n+16),n).all_coeffs())>0
lo=hypergeo(17);hi=hypergeo(16)
mins=[]
for p,sign in [(hi,-1),(lo,1)]:
    p=[sign*a for a in p]; p[0]+=7
    coeff=[b for j in range(16) for b in bernstein(p,F(j),F(j+1))]
    print('min coefficient',min(coeff),'count',len(coeff))
    assert min(coeff)>0
    mins.append(min(coeff))
assert mins==[F(14534922829640743,16307947661630625),F(94218574664099075942141880845,22395311307145684506642481152)]
assert poly_value(hi,F(9))<0<poly_value(lo,F(16))

def bessel_sum(nu,n):
    return sum(F((-4)**j*2**nu,factorial(j)*factorial(j+nu)) for j in range(n+1))
assert bessel_sum(0,16)<-F(3,8)
assert -F(1,8)<bessel_sum(1,15)<bessel_sum(1,16)<0

# Exact Laurent-polynomial derivation of the quadratic form.
s=S.symbols('s',positive=True);u,v=S.symbols('u v')
def diff(f):
    return S.expand(S.diff(f,s)-v*S.diff(f,u)+(u-v/s)*S.diff(f,v))
J=[u,v]
for j in range(1,5):J.append(S.expand(2*j/s*J[-1]-J[-2]))
h=u*J[5]/s**5
for k in range(3,6):h=S.expand(s/2*diff(h)+k*h)
Q=S.expand(s**4*h)
z=S.symbols('z')
A=-z/2+15-96/z;B=S.Rational(15,4)-54/z+192/z**2
C=z/2-19+156/z-384/z**2
assert S.expand(Q-(A*u*u+2*s*B*u*v+C*v*v).subs(z,s*s))==0
T=S.factor(A+C);R2=S.factor((A-C)**2/4+z*B**2)
assert S.simplify(A*C-z*B**2+(4*z*z-47*z+96)/16)==0
p=S.factor(S.diff(R2,z));q=S.factor(p*p-S.diff(T,z)**2*R2)
expected=[[8,721,26960,536960,5977984,35250176,85622784],
          [64,7440,376737,10880096,195469824,2234310144,15868862464,63953829888,111641886720]]
for expr,exp in zip([p,q],expected):
    num,den=S.fraction(expr)
    coeff=S.Poly(num.subs(z,z+16),z).all_coeffs()
    print('eigen shift coefficients',coeff,'denominator',den)
    assert coeff==exp and min(coeff)>0
assert F(16)*F(3,8)**2*F(29,8)>7
assert F(16)*F(3,8)**2*F(43,8)>7
assert (F(29,8)-1)/F(9,2)>F(1,3)
print('All exact rational/algebraic certificates PASS.')
