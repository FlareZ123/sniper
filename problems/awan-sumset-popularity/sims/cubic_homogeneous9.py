"""Exact rational-algebra certificate for the cubic homogeneous exclusion."""
import sympy as S
p,q,l,z,w,k=S.symbols("p q l z w k")
Ks=l**4+4*l**3*p+6*l*l*p*p+8*p**3*q
Km=l**4+4*l**3*p-4*l**3*q-12*l*l*p*q
Kt=l**4-4*l**3*q+6*l*l*q*q+8*p*q**3
det=S.expand((-Km+S.Rational(1,3))**2-4*(-Ks-S.Rational(1,3))*(-Kt-S.Rational(1,3)))
# Substitute q=p-z and reduce p²-pz+(1+l²)/4=0.
E=(6*l**4-4*l*l+2)*z*z+12*l**5*z+6*l**6+4*l**4+l*l-2
assert S.expand(S.rem(S.expand(det.subs(q,p-z)),p*p-p*z+(1+l*l)/4,p)-S.Rational(4,3)*E)==0
assert S.expand(S.discriminant(E,z)-8*(l*l-1)**2*(2-l*l))==0
LL=-4*k/(k*k+2)
WW=2*(2-k*k)/(k*k+2)
assert S.cancel(WW*WW+2*LL*LL-4)==0
Z=S.cancel((-6*LL**5+(1-LL*LL)*WW)/(6*LL**4-4*LL*LL+2))
Dk=k**4-8*k**3+20*k*k+16*k+4
F=k**4-16*k**3+36*k*k+32*k+4
assert S.cancel(Z*Z-(1+LL*LL)-8*k*k*F/Dk**2)==0
assert S.expand(Dk-((k*k-4*k-2)**2+8*k*k))==0
# Integer parity valuation certificate: primitive pairs modulo 8
for m in range(8):
    for n in range(8):
        if m%2==n%2==0:
            continue
        ff=m**4-16*m**3*n+36*m*m*n*n+32*m*n**3+4*n**4
        if m%2:
            assert ff%2==1
        else:
            assert ff%8==4
print("PASS: mixed-sign determinant, ellipse parametrization, and 2-adic contradiction")

K=l*l+4*p*q
assert S.expand(Ks+Kt-(2*(2*l*l+K)*(p-q)**2+4*l**3*(p-q)+K*l*l+K*K))==0
assert S.expand(Km-(4*l**3*(l+p-q)-3*K*l*l))==0
assert S.expand(Ks-Kt-2*(p+q)*((2*l*l+K)*(p-q)+2*l**3))==0
A,B,R,T,b=S.symbols("A B R T b")
U1=2*(2*A+1)*A*R*R+4*A*A*R+A+1
U2=2*(2*B-1)*B*T*T+4*B*B*T-B+1
V1=4*A*A*(1+R)-3*A
V2=4*B*B*(1+T)+3*B
J1=4*A*(A*R*R+1-A)*((2*A+1)*R+2*A)**2
J2=4*B*(B*T*T-1-B)*((2*B-1)*T+2*B)**2
D=4*B*B
N=-4*A*A*(1+R)+3*A-4*B*B-3*B
assert S.cancel((V1+V2).subs(T,N/D))==0
Uh=S.expand(D**2*U1+2*(2*B-1)*B*N*N+4*B*B*N*D+(1-B)*D**2)
Jh=S.expand(D**4*J1-4*B*(B*N*N-(1+B)*D**2)*((2*B-1)*N+2*B*D)**2)
assert S.cancel(Uh-D**2*(U1+U2.subs(T,N/D)))==0
assert S.cancel(Jh-D**4*(J1-J2.subs(T,N/D)))==0
L=2*A**3*B-A**3+2*A*B**3+B**3
M=4*A**4*B**2-4*A**4*B+A**4-8*A**3*B**3+36*A**3*B**2+4*A**2*B**4-36*A**2*B**3+34*A**2*B**2+4*A*B**4+B**4
resultant=S.resultant(Uh,Jh,R)
assert S.expand(resultant-2**34*A**4*B**20*(A-B)**4*L**2*M)==0
assert S.expand(M.subs(B,A*b)-A**4*((2*A*b*(b-1)+(b*b-8*b+1))**2+16*b*(b-1)**2))==0
print("PASS: exact degree-(2,4) Sylvester resultant and positive branch certificate")
AA=(1-b**3)/(2*b*(1+b*b))
BB=b*AA
subs={A:AA,B:BB}
C=13*b**6+12*b**5+8*b**4+20*b**3-5*b*b+8*b-8
Fcoef=4*(b-1)*(b+1)*(b*b+b+1)*(2*b*b-b+2)
assert S.expand(Fcoef-(8*b**6+4*b**5+4*b**4-4*b*b-4*b-8))==0
assert S.cancel((U1+U2.subs(T,N/D)).subs(subs)-(Fcoef*R+C)/(4*b*b*(b*b+1)*(b*b+b+1)))==0
Js=S.cancel((J1-J2.subs(T,N/D)).subs(subs).subs(R,-C/Fcoef))
expected=(b-1)**3*(b*b+b+1)*(16*b**4-15*b**3+34*b*b-15*b+16)/(16*b*(b+1)*(b*b+1)*(2*b*b-b+2)**2)
assert S.cancel(Js-expected)==0
assert S.expand((U1+U2).subs({B:A,T:-2-R})-2*(2*A*R+2*A-1)**2)==0
assert S.cancel((A*R*R+1-A).subs(R,1/(2*A)-1)-1/(4*A))==0
assert S.cancel((B*T*T-1-B).subs({B:A,T:-1/(2*A)-1})-1/(4*A))==0
print("PASS: both remaining resultant branches excluded exactly")
