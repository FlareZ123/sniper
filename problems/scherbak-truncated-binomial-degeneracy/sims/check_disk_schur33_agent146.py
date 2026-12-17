"""Exact polynomial certificate for gap (3,3), no sampling in b,q.

Let U=b-q-4>=0, V=q-4>=0.  Scale K33(t) by t=R*z,
R=(2q+1)/(2b-1), then clear the positive denominator.
At each Schur step the two endpoint differences have strictly
positive constant coefficients and nonnegative other coefficients.
"""
import sympy as s

U,V,b,q,t=s.symbols('U V b q t')
# Unscaled elimination polynomial, with a nonzero scalar removed.
K = [
 b*(b-1)*(b+2)*(b+3),
 2*b*(b+3)*(q*b+2),
 3*q*q*b*b+3*q*q*b+2*q*q-3*q*b*b+13*q*b+6*q+2*b*b-6*b+4,
 2*(q-1)*(q+2)*(q*b+q-b+1),
 (q-2)*(q-1)*(q+1)*(q+2),
]
# Independently reconstruct K from the affine section recurrence.
B=[s.Integer(1)]
for j in range(-2,4):
    B.append(s.factor(B[-1]*(q-j)/(b+j)))
P=B[0]*t*t+B[1]*t+B[2]
Q=B[3]*t*t+B[4]*t+B[5]
el=P*(B[6]-B[3]*t**3)-Q*(B[3]-t**3)
pol=sum(c*t**(4-i) for i,c in enumerate(K))
scalar=s.factor(el.coeff(t,0)/K[-1])
# coeff(t,0) on unexpanded expression can be zero: use substitution.
scalar=s.factor(el.subs(t,0)/K[-1])
assert scalar != 0
assert s.cancel(el-scalar*pol)==0
# Establish that the scaling factor is nonzero throughout domain
# via its numerator and denominator factorizations.
print("elimination scalar:",scalar)
num,den=s.fraction(s.factor(scalar))
for h in (num,den):
    p=s.Poly(h.subs(b,q+4+U).subs(q,4+V),U,V)
    assert p.coeff_monomial(1)!=0
    sig=1 if p.coeff_monomial(1)>0 else -1
    assert all(sig*c>=0 for c in p.coeffs())
# Exact Schur reduction on the polynomial ring Z[U,V].
coeff=[s.Poly((c*(2*q+1)**(4-i)*(2*b-1)**i).subs(b,q+4+U).subs(q,4+V),U,V)
       for i,c in enumerate(K)]
for degree in range(4,0,-1):
    assert len(coeff)==degree+1
    A,D=coeff[0],coeff[-1]
    row=[]
    for p in (A-D,A+D):
        assert p.coeff_monomial(1)>0
        assert all(c>0 for c in p.coeffs())
        row.append((len(p.coeffs()),min(p.coeffs())))
    print("degree",degree,"minus/plus (terms,min coefficient)",row)
    if degree>1:
        coeff=[A*coeff[i]-D*coeff[-1-i] for i in range(degree)]
print("PASS: all four universal Schur inequalities")
