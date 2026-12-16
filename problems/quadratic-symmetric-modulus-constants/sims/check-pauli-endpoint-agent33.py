"""Exact symbolic checks for the Pauli endpoint witness and support budget."""
import sympy as S
I=S.eye(2); X=S.Matrix([[0,1],[1,0]]); Z=S.diag(1,-1)
Q=[]; H=[]; K=[]
for s in (1,-1):
    h=I/2+Z/4+s*X/4
    k=s*I/2+3*X/4-s*Z/4
    q=I+s*X/2
    assert h*h+k*k==q*q
    assert q.eigenvals()=={S.Rational(1,2):1,S.Rational(3,2):1}
    H.append(h); K.append(k); Q.append(q)
assert sum(Q,S.zeros(2))==2*I
assert sum(H,S.zeros(2))**2+sum(K,S.zeros(2))**2==S.diag(S.Rational(9,2),S.Rational(5,2))
print("PASS: rational witness, positive square roots, exact endpoint")
a,b,c=S.symbols("a b c", real=True)
M=S.Matrix([[a,b],[b,c]]); J=S.Matrix([[0,-1],[1,0]])
assert M+J.T*M*J==(a+c)*I
t=S.symbols("t",real=True)
assert S.simplify((1+2*t)**2/8+t*(1-t)/2-t-S.Rational(1,8))==0
assert S.simplify((1+2*t)/(2*S.sqrt(2))+(1-t)/S.sqrt(2)-3/(2*S.sqrt(2)))==0
print("PASS: exact J-rotation and support-function budget identities")
