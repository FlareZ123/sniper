"""Symbolic checks for common-factor degree bounds (SymPy)."""
import sympy as S
X,u,w,z,A,B,r,s=S.symbols('X u w z A B r s')
D=u*u*w*w-4*w**3-4*u**3*z-27*z*z+18*u*w*z
P2=6*A*u*z-2*A*w*w+B*u*w-9*B*z
P1=2*A*u*u*z-A*u*w*w+3*A*w*z+B*u*u*w-3*B*u*z-2*B*w*w
P0=z*(-A*u*w+9*A*z+2*B*u*u-6*B*w)
T=3*P2*X-A*u*w*w+9*A*w*z+2*B*u*u*w-6*B*w*w
K,u0,w0=S.symbols('K u0 w0')
for P in (P2,P1,P0):
    assert S.Poly(S.expand(P.subs({u:A*K+u0,w:B*K+w0})),K).degree()<=2
subs={u:-2*r-s,w:r*r+2*r*s,z:-r*r*s,X:s}
Dp=S.factor((S.diff(D,u)*A+S.diff(D,w)*B).subs(subs))
assert S.expand(Dp+4*r*(r-s)**3*(A*r+B))==0
assert S.expand(2*T.subs(subs)+Dp)==0
for m in range(12,1001,2):
    for e in range(max(0,2*m-4),2*m+6):
        for k in (0,1,2):
            eta=e-(4-k)*m
            if -4<=eta<=e-2*m:
                assert k==2
                assert e-3*m < -6
print('PASS: differential numerator pole bound, double-root discriminant derivative, and large-degree inequalities')
