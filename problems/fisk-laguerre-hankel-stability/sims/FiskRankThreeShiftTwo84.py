"""Exact symbolic checks for the rank-three shift-two stability theorem.
Run with Python 3 and SymPy; no numerical root test is used.
"""
import sympy as S

c, z, p, r = S.symbols('c z p r')
y = S.symbols('y1:4')
e1, e2, e3 = S.symbols('e1 e2 e3')
k = c*(c+2)
A = (c+1)*(c+3)
D = (c+2)*(c+6)
K = c*(c+1)
J = c*(c+1)**2*(c+2)
B = 2*c*(c+1)*(c+2)*(c+4)
C = c*(c+1)**2*(c+2)**2*(c+3)
P = (C + J*e1**2 + B*e2 + K*e2**2 + 2*A*e1*e3 + e3**2
     + 2*(c+1)*(k*A*e1+k*e1*e2+D*e3+e2*e3))
def eq(lhs, rhs):
    assert S.expand(lhs-rhs)==0, (lhs,rhs)
def lag(N):
    return S.expand(sum(S.binomial(N,j)*S.rf(c+j,N-j)*z**j for j in range(N+1)))
# The exact Christoffel determinant gives the polynomial P.
V = S.prod(y[j]-y[i] for i in range(3) for j in range(i+1,3))
det = S.Matrix([[lag(N).subs(z,x) for N in (2,3,4)] for x in y]).det()
eq(det, V*P.subs({e1:sum(y),e2:y[0]*y[1]+y[0]*y[2]+y[1]*y[2],e3:S.prod(y)}))
Q = S.Poly(P.subs({e1:3*z,e2:3*z**2,e3:z**3}), z)
a = Q.all_coeffs()
H = 128*c**6+768*c**5+1824*c**4+2176*c**3+1314*c**2+108*c-189
M = S.Matrix(6,6,lambda i,j: a[2*j-i+1] if 0<=2*j-i+1<=6 else 0)
expected = [6*(c+1),2*(c+1)*(35*c**2+73*c+42),
  16*(c+1)**2*(c+2)*(56*c**3+136*c**2+147*c+63),
  144*c*(c+1)**3*(c+2)*(56*c**5+352*c**4+895*c**3+1198*c**2+901*c+294),
  256*c*(c+1)**5*(c+2)**2*(c+3)*H,
  256*c**2*(c+1)**7*(c+2)**4*(c+3)**2*H]
for i in range(1,7):
    eq(M[:i,:i].det(method='domain-ge'),expected[i-1])
# Exact scalar identities and bracket used in the imaginary-boundary proof.
R=lambda p:C-B*p+K*p**2
T=lambda r:-J+2*A*r-r**2
f=lambda r:9*r**2-(D+9*k)*r+k*A
eq(R(p)-2*c*(c+1)*(c+2)*(4*c-1)*(p-A),K*(p**2-(D+9*k)*p+9*k*A))
eq(R(A),-c*(c+1)**2*(c+3)*(4*c+9))
eq(3*(c+3)*R(A)-A**2*(c+1)*(7*c**2+10*c-9),-(c+1)**2*(c+3)**2*(7*c**3+29*c**2+28*c-9))
eq(2*A*k*A-J*(D+9*k-A),-c*(c+1)**2*(c+2)*(7*c**2+10*c-9))
eq(J-k**2,k)
eq(f(2*A-k),28*c**3+215*c**2+426*c+252)
eq(T(k),c*(c+2)*(4*c+5))
eq(R(D)+3*D*T(k),c*(c+2)**2*(8*c**2+74*c+81))
eq(R(p)-R(D),K*(p-D)*(p-(c+2)**2))
assert H.subs(c,S.Rational(13,50))<0<H.subs(c,S.Rational(3,10))
assert (7*c**3+29*c**2+28*c-9).subs(c,S.Rational(13,50))>0
print('PASS: exact Christoffel determinant, six Hurwitz minors, nine boundary identities, three rational inequalities.')
