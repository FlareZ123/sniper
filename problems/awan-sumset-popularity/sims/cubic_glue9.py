"""Exact coefficient checks for the cubic gluing reduction."""
import sympy as S
s,t,x,u,v,p,q,l,a,d,P,Q=S.symbols("s t x u v p q l a d P Q")
f=lambda x:x**4-10*x*x
expr=S.cancel((f(x+a*u)-f(x))/u-(f(x+a*v)-f(x))/v)
br=6*a*a*x*x+4*a**3*(u+v)*x+a**4*(u*u+u*v+v*v)-10*a*a
assert S.expand(expr-(u-v)*br)==0
sq=6*a*a*(x+a*(u+v)/3)**2+a**4*(u*u-u*v+v*v)/3-10*a*a
assert S.expand(br-sq)==0
x0=p*s+q*t
x1=(-p-l)*s+q*t
x2=p*s+(l-q)*t
D=S.cancel(((f(x1)-f(x0))/s-(f(x2)-f(x0))/t)/(s-t))
K=l*l+4*p*q
ks=l**4+4*l**3*p+6*l*l*p*p+8*p**3*q
km=l**4+4*l**3*p-4*l**3*q-12*l*l*p*q
kt=l**4-4*l**3*q+6*l*l*q*q+8*p*q**3
assert S.expand(D-(ks*s*s+km*s*t+kt*t*t-10*K))==0
AA=l+2*p; BB=l-2*q
assert S.expand(ks*s*s+km*s*t+kt*t*t-(l*l*(AA*s+BB*t)**2+K*(2*p*p*s*s+2*q*q*t*t-l*l*s*t)))==0
yp=d+P*s+Q*t
ypart=S.expand(br.subs({x:yp,u:s,v:t}))
assert S.Poly(ypart,s,t).coeff_monomial(s)==12*a*a*d*P+4*a**3*d
assert S.Poly(ypart,s,t).coeff_monomial(t)==12*a*a*d*Q+4*a**3*d
Y=S.Poly(ypart.subs({P:-a/3,Q:-a/3}),s,t)
top=sum(k*s**i*t**j for (i,j),k in Y.terms() if i+j==2)
assert S.expand(top-a**4*(s*s-s*t+t*t)/3)==0
ks0=S.expand(ks.subs({p:P,q:Q,l:1}))
km0=S.expand(km.subs({p:P,q:Q,l:1}))
kt0=S.expand(kt.subs({p:P,q:Q,l:1}))
F=1+3*P-2*Q-4*P*Q+4*P*P*Q
G=-1-2*P+3*Q+4*P*Q+4*P*Q*Q
assert S.expand(ks0+km0-2*(P+1)*F)==0
assert S.expand(kt0+km0-2*(Q-1)*G)==0
assert S.expand(S.resultant(F,G,Q)+2*(2*P+1)**3*(2*P*P-3*P-1))==0
assert ks0.subs({P:-1,Q:1})==-5
assert ks0.subs({P:-S.Rational(1,2),Q:S.Rational(1,2)})==0
assert S.discriminant(4*Q*Q+Q-1,Q)==17
assert S.discriminant(2*P*P-3*P-1,P)==17
pairs=[(-6*s+3*t,-4*s-t),(3*t,2*s-t),(-6*s+3*t,-4*s+5*t)]
levels=[f(X)+f(Y) for X,Y in pairs]
example=-48*(2*s-t)*(16*s*s-16*s*t+13*t*t-5)
assert S.expand(levels[1]-levels[0]-s*example)==0
assert S.expand(levels[2]-levels[0]-t*example)==0
print("PASS: gluing quotient, completed square, negative-sign normal form, exact resultant and reducible example")
