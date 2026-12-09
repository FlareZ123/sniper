# Symbolic coefficient identity checks, no profile census.
import sympy as S
p=11
b,c,e,f,g,t=S.symbols('b c e f g t')
def red(expr):
    out=[0]*11
    for (j,),v in S.Poly(S.expand(expr),t).terms():
        out[0 if j==0 else (j-1)%10+1]+=v
    return [S.Poly(v,b,c,e,f,g,modulus=p).as_expr() for v in out]
def zero(expr):
    return S.Poly(S.expand(expr),b,c,e,f,g,modulus=p).is_zero
def powers(P,Q):
    return [None,P,P*P-2*Q,P**3-3*P*Q,P**4-4*P*P*Q+2*Q*Q,P**5-5*P**3*Q+5*P*Q*Q]
A=powers(t**5+e*t*t+f*t+g,5*(1-t**10))
R3=red(A[3]);R4=red(A[4])
assert zero(R3[9]-3*e*e) and zero(R3[10]+4*g)
assert zero(R4[10].subs({e:0,g:0})+5)
d=-b*c;E=b*b*c-6*c*c;F=-b*E-c*d;q=-6*b*b-c
P=t**6+b*t**5+c*t**4+d*t**3+E*t*t+F*t+g
A=powers(P,q*(1-t**10))
R2,R3,R4,R5=map(red,A[2:])
assert all(zero(R2[k]) for k in range(7,11))
assert zero(R3[9]-b*c*c*(3*b**4+b*b*c+c*c))
assert zero(R3[10]-(-3*b**4*c*c-5*b*b*c**3-4*b*b*g+2*c**4+3*c*g))
assert zero(R4[10].subs({c:0,g:0})+5*b**4)
# Compare coefficient-by-coefficient because zero() treats t as a coefficient.
assert all(zero(v) for v in S.Poly(S.expand(P.subs(c,-6*b*b)-((t+2*b)**6+g-(2*b)**6)),t).all_coeffs())
sub={b:0,g:3*c**3}
assert zero(R4[10].subs(sub)-2*c*c*(c**5+1))
assert zero(R3[8].subs(sub)-(1-2*c**5))
assert zero(R4[9].subs(sub))
assert zero(R5[10].subs(sub)-(c**10+5*c**5+1))
print("PASS: normalized fifth-signature coefficient identities")
