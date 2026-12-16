import sympy as S
x,m,u,U,v,V,N,s,T,r,k,t=S.symbols('x m u U v V N s T r k t')
X=m/x
norm=u*U
R=norm-(x+v+X+V)
C=U*(x+v-norm)-x
Cb=u*(X+V-norm)-X
ell=-2*norm*R-(u*x+U*X)-(x+v)*(X+V)
D=S.expand(ell**2-4*C*Cb*R)
Dk=S.expand(D.subs({v:U,V:u},simultaneous=True))
assert S.expand(Dk.coeff(x,1)-4*(U-1)*(u**3-m))==0
assert Dk.coeff(x,2)==Dk.coeff(x,-2)==0
A=2*(N*N+m)-(N+m)*s
B=N*N+m*m+4*m*N*s-2*m*s*s-10*m*N+4*m*s
H=N-s+1
Deta=S.expand(((2*N-s)*T-2*N*N+2*N*s-m-N)**2-4*H*(m+N*N-N*T)*(N-s-T))
assert S.expand(Deta-(s*s-4*N)*T*T-2*A*T-B+2*m*(s*s-4*N))==0
expr=S.factor((B+2*m*(s*s-4*N)).subs(m,r*N).subs(s,2*(N+r)/(1+r)))
assert S.cancel(expr-N*(8*r*N*N+(r**3-9*r*r-9*r+1)*N+8*r*r)/(1+r))==0
P=8*r*N*N+(r**3-9*r*r-9*r+1)*N+8*r*r
assert S.factor(S.discriminant(P,N)-(r-1)**4*(r*r-14*r+1))==0
r0=-2*(k+7)/(k*k-1)
N0=(k-1)*(k+7)**2/(16*(k+1)**2)
assert S.cancel(P.subs({r:r0,N:N0}))==0
assert S.cancel(4*(N0-1)*(N0-r0*r0)/(1+r0)**2-(k+7)**2*(k*k+2*k+13)**2/(64*(k+1)**2*(k+3)**2))==0
assert S.cancel((16*r*N+(r+1)*(r*r-10*r+1)-(r-1)**2*(1+k*r)).subs({r:r0,N:N0}))==0
def mod2(z,vars):
 return S.Poly(S.expand(z),*vars,modulus=2).is_zero
h=u*U+u+U; A0=u*(U+1); B0=(u+1)*(U+1)*(m+(u*U)**2)
assert mod2(A0*A0*h+B0+A0*(m+u*U)-(U+1)*(m+u**3),(u,U,m))
F=(N+s+1)*(m+N*N+N*T)*(N+s+T)
F0=S.cancel(F.subs(T,(m+N)/s)*s*s)
F1=(N+s+1)*(m+N*s)
assert mod2(F1*F1+F0-(N+s+1)*(N**3+m*m+m*(s**3+N*s)),(N,s,m))
print('All symbolic identities PASS')
