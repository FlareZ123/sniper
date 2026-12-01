"""Exact symbolic checks for the primitive-pair polynomial obstruction.
Requires SymPy; the proof itself is elementary.
"""
import sympy as S
a,b,c,s,h,K,v=S.symbols('a b c s h K v', nonzero=True)
j=-(a*s+b*h)/c
f=s**3+h**3+j**3-3*K*s*h*j
l2=1-(a/c)**3; l3=1-(a/b)**3; delta=l3-l2
beta=a/b-a*b**2/c**3
alpha=-2*a**2*b/c**3-a**2/b**2
gamma=3*a/c
V=beta*h+(alpha+gamma*K)*s
assert S.cancel(f-(l2*s**3-(b/a)*delta*s**2*h-(c/a)*h*j*V))==0
H=-(alpha+gamma*K)/beta
J=-(a+b*H)/c
A=l2-(b/a)*delta*H
B=-(b/a)*delta/beta-(c/a)*H*J
C=-(c/a)*(J-(b/c)*H)/beta
D=b/(a*beta**2)
assert S.cancel(f.subs(h,H*s+v/beta)-(A*s**3+B*s**2*v+C*s*v**2+D*v**3))==0
assert [S.Poly(S.cancel(x),K).degree() for x in (A,B,C,D)]==[1,2,1,0]

X,A0,A1,B0,B1,C0=S.symbols('X A0 A1 B0 B1 C0')
u=A1*K+A0; w=B1*K+B0; z=C0
F=X**3+u*X**2+w*X+z
Disc=u*u*w*w-4*w**3-4*u**3*z-27*z*z+18*u*w*z
P2=6*A1*u*z-2*A1*w*w+B1*u*w-9*B1*z
P1=2*A1*u*u*z-A1*u*w*w+3*A1*w*z+B1*u*u*w-3*B1*u*z-2*B1*w*w
P0=z*(-A1*u*w+9*A1*z+2*B1*u*u-6*B1*w)
P=P2*X**2+P1*X+P0
T=3*P2*X+(-A1*u*w*w+9*A1*w*z+2*B1*u*u*w-6*B1*w*w)
assert S.expand(Disc*S.diff(F,K)+P*S.diff(F,X)-T*F)==0
assert S.expand(Disc).coeff(K,4)==A1**2*B1**2
assert S.expand(T.subs(X,-A1*K)).coeff(K,3)==4*A1**2*B1**2

a1,a0,b2,b1,b0,c1,c0,d0,p1,p0,R,V0=S.symbols('a1 a0 b2 b1 b0 c1 c0 d0 p1 p0 R V0')
aa=a1*K+a0; bb=b2*K*K+b1*K+b0; cc=c1*K+c0; pp=p1*K+p0
ff=aa*s**3+(R-aa*pp)*s**2*v+cc*s*v**2+d0*v**3
assert S.expand(ff-(s*s*(aa*(s-pp*v)+R*v)+cc*s*v*v+d0*v**3))==0
newA=R*pp**2+cc*pp+d0
newB=aa*pp**2+2*R*pp+cc
newC=2*aa*pp+R
assert S.expand(ff.subs(s,pp*v+V0)-(newA*v**3+newB*v*v*V0+newC*v*V0*V0+aa*V0**3))==0
print('PASS: exact pair-sum reduction, coefficient degrees, cubic differential identity, leading coefficients and both quotient transformations')
