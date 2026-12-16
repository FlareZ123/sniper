"""Exact algebra for the uniform degree-seven line-graph neighborhood lemma.
Requires SymPy. Generic symbolic identities prove the polynomial formulas;
small matrix checks address only the explicitly discussed r<=3 boundaries.
"""
import sympy as S
m,c,x,t=S.symbols('m c x t')
Qplus=t*t-(m-1)*t-c
Qminus=t*t-(m-3)*t+c-2*m+2
Aplus=S.Matrix([[c,m-c],[c,m-c-1]])
Aminus=S.Matrix([[c-2,m-c],[c,m-c-1]])
assert S.expand((t*S.eye(2)-Aplus).det()-Qplus)==0
assert S.expand((t*S.eye(2)-Aminus).det()-Qminus)==0
P=t*(t+1)*(t+2)*Qplus*Qminus
g=x*(x-1)*(x-2)*(x*x+(m-1)*x-c)*(x*x+(m-3)*x+c-2*m+2)
assert S.expand(g+P.subs(t,-x))==0
D,remainder=S.div(S.expand(g+P),x+t,t)
assert remainder==0 and S.Poly(D,m,c,x,t).domain==S.ZZ
assert S.expand((x+t)*D-g-P)==0
assert S.degree(P,t)==7 and S.degree(D,t)==6
print('Generic quotient characteristic polynomials and integer inverse identity PASS')
for substitution,annihilator in [(0,(t+1)*(t-m+1)),(m,t*(t+2)*(t-m)*(t-m+2))]:
 assert S.rem(S.expand(P.subs(c,substitution)),S.expand(annihilator),t)==0
print('Generic boundary factorizations c=0 and c=m PASS')

def mat_eval(poly,A):
 out=S.zeros(A.rows);I=S.eye(A.rows)
 for coefficient in S.Poly(poly,t).all_coeffs():out=out*A+coefficient*I
 return out

checks=0
for mm in range(3):
 for cc in range(mm+1):
  K=S.ones(mm)-S.eye(mm)
  M=S.diag(*([1]*cc+[0]*(mm-cc))) if mm else S.zeros(0)
  A=K.row_join(M).col_join(M.row_join(K))
  assert mat_eval(P.subs({m:mm,c:cc}),A)==S.zeros(2*mm)
  checks+=1
assert checks==6
# The unshifted Green scalar x=Lambda/ci is >2. The two quadratics
# are positive there: their values at 1 and 2, respectively, and their
# derivatives on x>2 have the displayed nonnegative/positive bounds.
q1=x*x+(m-1)*x-c
q2=x*x+(m-3)*x+c-2*m+2
assert S.expand(q1.subs(x,1)-(m-c))==0
assert S.expand(q2.subs(x,2)-c)==0
assert S.expand(S.diff(q1,x)-(2*x+m-1))==0
assert S.expand(S.diff(q2,x)-(2*x+m-3))==0
print('All six small-r boundary matrices and nonvanishing algebra PASS')
