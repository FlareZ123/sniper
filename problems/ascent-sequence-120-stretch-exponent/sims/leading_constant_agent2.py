import sympy as S

t,s,z=S.symbols('t s z')
a=1-t
A=t/a**2+t**2*z/a**3
B=s/a+t**2*z/a**2+t*z*s/a**2
C=t*z*s/a
D=(1-B)**2-4*A*C
p=t**3+5*t**2-8*t+1
xi=(39-26*t-5*t*t)/7
sub={s:1/xi,z:xi}

def red(f):
    n,d=S.cancel(f.subs(sub)).as_numer_denom()
    return S.rem(S.rem(n,p,t)*S.invert(S.rem(d,p,t),p,t),p,t)

L=lambda f: -s*S.diff(f,s)+z*S.diff(f,z)
V=(1-B)/(2*C)
W=t*(1/a+V)/(1-s)
assert red(D)==0 and red(L(D))==0
assert red(V)==(t*t+8*t+9)/7
assert red(W)==(t*t+8*t+2)/7
assert red(s*S.diff(D,s)/(t*S.diff(D,t)))==(4-3*t-t*t)/7
assert red(z*S.diff(D,z)/(t*S.diff(D,t)))==(4-3*t-t*t)/7
assert red(L(L(D))/(2*t*S.diff(D,t)))==(5-t-t*t)/28
P=[t/a**2/V,t*t*z/a**3/V,s/a,t*t*z/a**2,t*z*s/a**2,C*V]
assert red(sum(P)-1)==0
assert red(P[0]+P[1]-P[5])==0
assert red(P[1]+P[3]-P[2])==0
T=[1,2,0,2,1,1]; E=[2,3,1,2,2,1]; K=[0,0,1,0,1,1]; J=[0,1,0,1,1,1]
mu=sum(P[i]*(T[i]+E[i]*t/a) for i in range(6))
kappa=(4-3*t-t*t)/7
assert red(sum(P[i]*K[i] for i in range(6))-kappa*mu)==0
assert red(sum(P[i]*J[i] for i in range(6))-kappa*mu)==0
lo,hi=S.Rational(137,1000),S.Rational(138,1000)
assert p.subs(t,lo)>0 and p.subs(t,hi)<0
assert S.diff(p,t).subs(t,hi)<0
rho=next(r for r in S.nroots(p,n=40) if lo<r<hi)
M=(5-rho-rho**2)/28
k=kappa.subs(t,rho)
Kstar=(3*S.pi**2*k*k/(4*M))**S.Rational(1,3)
print('exact discriminant, drift, resource and curvature identities: PASS')
print('rho=',rho,' kappa=',S.N(k,15),' M=',S.N(M,15),' K*=',S.N(Kstar,15))
