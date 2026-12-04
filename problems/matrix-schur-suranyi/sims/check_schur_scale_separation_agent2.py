"""Exact scale-separated Schur counterexample identities. Requires SymPy."""
import sympy as s
b,c,B,C,t=s.symbols('b c B C t')
P=s.diag(1,0);Q=s.ones(2)/2;I=s.eye(2)
R=s.Matrix([[1,t],[t,t*t]])/(1+t*t)
assert P*P==P and Q*Q==Q and (R*R-R).applyfunc(s.cancel)==s.zeros(2)
A=P;V=b*Q;W=c*I+(1-c)*R
F=s.trace(P*(A-V)*(A-W)+B*Q*(V-A)*(V-W)+(C*I+(1-C)*R)*(W-A)*(W-V))
N0=B*(b*b-b-b*c/2+s.Rational(1,2))+C*(c*c-b*c/2)
N1=(B*(1-c)*(1-2*b)+b*C*(2*c-1)-b*c)/2
N2=B*(b*b-b-b*c/2+c/2)+C*(c*c-c+b*(1-c)/2)+b*c/2-b-c+2
assert s.cancel((1+t*t)*F-(N0+N1*t+N2*t*t))==0
# k=4 polynomial asymptotic witness b=x^4,c=x^3,t=x^7/8.
x=s.symbols('x')
N=s.expand((N0+N1*t+N2*t*t).subs({B:b**4,C:c**4}).subs({b:x**4,c:x**3,t:x**7/8}))
assert all(N.coeff(x,j)==0 for j in range(14))
assert N.coeff(x,14)==-s.Rational(1,32)
# Exact positive definite witness at x=1/5, shift 1/5^6.
n=5;b0=s.Rational(1,n**4);c0=s.Rational(1,n**3);t0=b0*c0/8;tau=s.Rational(1,n**6)
R0=R.subs(t,t0)
X=[P+tau*I,b0*Q+tau*I,c0*I+(1-c0)*R0+tau*I]
for A in X:
    assert A==A.T and A[0,0]>0 and A.det()>0
F4=sum(s.trace(X[i]**4*(X[i]-X[(i+1)%3])*(X[i]-X[(i+2)%3])) for i in range(3))
assert F4==-s.Rational(9833465456557121209189,9094947017752565443515777587890625)
Y=[P,Q,R0];W=[]
for i in range(3):
    D=(X[i]-X[(i+1)%3])*(X[i]-X[(i+2)%3])
    W.append((s.trace(Y[i]*D),s.trace((I-Y[i])*D)))
H=W[0][0]+W[2][0];L=W[0][1]+W[1][1]
M=W[1][0];T=W[2][1]
assert (H,L,M,T)==(-s.Rational(313999,61035156250156250),
 s.Rational(122071681560003,244140625000625),
 s.Rational(76049339456250936,152587890625390625),
 s.Rational(1757774061942,30517578125078125))
assert H<0 and L>0 and M>0 and T>0
assert s.Rational(0)<tau<b0+tau<c0+tau<1+tau
for k in range(1,9):
    direct=sum(s.trace(X[i]**k*(X[i]-X[(i+1)%3])*(X[i]-X[(i+2)%3])) for i in range(3))
    spectral=H*(1+tau)**k+L*tau**k+M*(b0+tau)**k+T*(c0+tau)**k
    assert direct==spectral
print('PASS: exact projection/power identity, leading asymptotic term, PD witness, four spectral weights and eight integer replays')
