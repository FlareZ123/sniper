# Exact symbolic certificate in characteristic 17.
import sympy as sp
p=17
q0,q1,q2,r0,r1,r2,r3,s0,s1,s2,s3,s4=sp.symbols('q0 q1 q2 r0 r1 r2 r3 s0 s1 s2 s3 s4')
q=[q0,q1,q2];r=[r0,r1,r2,r3];s=[s0,s1,s2,s3,s4];V=q+r+s
L=[
6*r1**2+16*r0*r2+11*q2*s0+10*q1*s1+16*q0*s2+4*q0*q1**2+q0**2*q2,
6*r2**2+16*r1*r3+16*q2*s2+10*q1*s3+4*q1**2*q2+11*q0*s4+q0*q2**2,
6*r1*r2+14*r0*r3+14*q2*s1+2*q1*s2+4*q1**3+14*q0*s3+q0*q1*q2,
r3*s2+16*r2*s3+2*r1*s4+4*q1**2*r3+q0*q2*r3,
3*r3*s1+16*r2*s2+6*r0*s4+4*q1**2*r2+q0*q2*r2,
6*r3*s0+16*r1*s2+3*r0*s3+4*q1**2*r1+q0*q2*r1,
2*r2*s0+16*r1*s1+r0*s2+4*q1**2*r0+q0*q2*r0,
r3*s1+16*r1*s3+8*r0*s4+15*q2**2*r0+q1*q2*r1+8*q1**2*r2+q0*q1*r3,
13*r3*s0+9*r2*s1+8*r0*s3+8*q1*q2*r0+13*q1**2*r1+8*q0*q1*r2+q0**2*r3]
X,Y=sp.symbols('X Y');A=sp.symbols('a:f');a,b,c=[A[2*i]*X+A[2*i+1]*Y for i in range(3)]
Q=a*a+b*b+c*c;R=a*b*c;S=a*a*b*b+a*a*c*c+b*b*c*c
coeff=lambda f,d:[sp.Poly(f,X,Y).coeff_monomial(X**(d-i)*Y**i) for i in range(d+1)]
sub=dict(zip(V,coeff(Q,2)+coeff(R,3)+coeff(S,4)))
for j,l in enumerate(L):assert sp.Poly(l.subs(sub,simultaneous=True),*A,modulus=p).is_zero,j
F=12*s0*s4-3*s1*s3+s2*s2-(q0*q2-13*q1*q1)**2 # 1/4 = 13 mod 17
assert sp.Poly(F.subs(sub,simultaneous=True).subs({A[4]:0,A[5]:0}),*A[:4],modulus=p).is_zero
I=lambda z:12*z[0]*z[4]-3*z[1]*z[3]+z[2]**2
u,v,w,z=sp.symbols('u v w z')
S0=sum(s[i]*X**(4-i)*Y**i for i in range(5));S1=S0.subs({X:u*X+v*Y,Y:w*X+z*Y},simultaneous=True)
assert sp.Poly(I(coeff(S1,4))-I(s)*(u*z-v*w)**4,*s,u,v,w,z,modulus=p).is_zero
Z=sp.symbols('Z');roots=[a+b+c,a-b-c,-a+b-c,-a-b+c]
assert sp.Poly(sp.prod(Z-x for x in roots)-(Z**4-2*Q*Z**2-8*R*Z+Q**2-4*S),*A,X,Y,Z,modulus=p).is_zero
print('PASS: nine weight-6/7 identities, quartic invariant, covariance and Newton polynomial')
