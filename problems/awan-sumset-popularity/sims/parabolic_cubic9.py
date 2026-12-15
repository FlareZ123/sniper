"""Exact algebra checks supporting parabolic-cubic-identities-agent9.md."""
import itertools
import sympy as S

t,x,y,z,a,b,c,d,p0,p1,p2,p3,p4=S.symbols(
    "t x y z a b c d p0 p1 p2 p3 p4", real=True)
C=(1-t*t)/(1+t*t)
U=2*t/(1+t*t)
e1=1-C+U
e2=1-U-C
assert S.cancel(C*C+U*U-1)==0
assert S.cancel(5*(C+U-1)/(C*U)-5*(1+t*t)/(1+t))==0
assert S.cancel(5*(C-U-1)/(-C*U)-5*(1+t*t)/(1-t))==0
R=S.Matrix([[C,-U],[U,C]])
assert (R.T*R-S.eye(2)).applyfunc(S.cancel)==S.zeros(2)
V=S.Matrix([x,y,z])
M=V*V.T
for i,j,k in itertools.permutations(range(3)):
    assert S.expand(M[i,i]*M[j,k]-M[i,j]*M[i,k])==0

T=a*t*t+b*t+c
P=lambda u: p4*u**4+p3*u**3+p2*u**2+p1*u+p0
F=S.Poly(P(T),t)
assert S.expand(F.nth(8)-p4*a**4)==0
assert S.expand(F.nth(7)-4*p4*a**3*b)==0
D=S.div(P(x)-P(y),x-y,x)[0]
leading=(x+y)*(x*x+y*y)
assert S.expand(D).coeff(p4)==S.expand(leading)
diff=S.Poly(S.expand(D.subs(y,y+c)-D),x,y)
top2=sum(coef*x**i*y**j for (i,j),coef in diff.terms() if i+j==2)
assert S.expand(top2-c*p4*S.diff(leading,y))==0

# Every integer multiplicity partition under the degree budget.
for budget,expected in [(2,4),(3,8)]:
    choices=[v for n in range(budget+1)
             for v in itertools.product(range(1,budget+1),repeat=n)
             if sum(v)<=budget]
    assert max(S.prod(m+1 for m in v) for v in choices)==expected
    if budget==3:
        assert max(S.prod(m+1 for m in v) for v in choices
                   if all(m%2==0 for m in v))==3
print("PASS: rotation determinant ratios, rank-one identities, parabola and cubic coefficients, exact allocation budgets")

