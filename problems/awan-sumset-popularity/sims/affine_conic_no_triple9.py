"""Exact symbolic replay for Agent9 affine-conic no-triple companion."""
import math
import sympy as z

def eq(a,b=0):
    assert z.cancel(a-b)==0, (a,b)

h=5
a,b,c,d,t,l,k,u,r,lam=z.symbols("a b c d t l k u r lam")
f=lambda x:x**4-10*x**2
P=z.Poly(f(a*l+c)+f(b*l+d),l)
eq(P.nth(3),4*(a**3*c+b**3*d))
eq(P.nth(1),4*(a*c*(c*c-5)+b*d*(d*d-5)))
eq((a*c*(c*c-5)+b*d*(d*d-5)).subs({b:a*t,c:-t**3*d}),a*t*d*(1-t*t)*((1+t*t+t**4+t**6)*d*d-5))
eq((1+t**4)**2/(1+t*t+t**4+t**6),(1+t**4)/(1+t*t))
for U,V in [(1,2),(1,3)]:
    result=5*(U**4+V**4)//(U*U+V*V)
    assert 5*(U**4+V**4)%(U*U+V*V)==0 and math.isqrt(result)**2!=result
assert {U*U+V*V for U in range(1,4) for V in range(1,4) if 10%(U*U+V*V)==0}=={2,5,10}

A,B,C=z.symbols("A B C")
p=z.Matrix([1-A,-2*B,-C])
q=z.Matrix([-A,-2*B,1-C])
hv=z.Matrix([A,2*B,C])
K=z.Matrix([[0,0,1],[0,-2,0],[1,0,0]])
J=z.Matrix([[0,0,z.Rational(1,2)],[0,-z.Rational(1,4),0],[z.Rational(1,2),0,0]])
M=p*p.T+q*q.T+lam*K
eq((hv.T*M.adjugate()*hv)[0],2*(-(A*A+C*C)*lam+2*(A*C-B*B)*lam**2+2*B*B))
eq(M.det(),2*lam*(lam**2+(4*(A*C-B*B)-2*(A+C))*lam-(A+C-1)**2+4*B*B))
eq((hv.T*J*hv)[0],A*C-B*B)
s=1+t*t
L=1+(4*k-1)*t*t
R=1+k*(t*t-1)
av=(2*k*t*t+2*k*t-t+1)/s
cv=(2*k*t*t-2*k*t+t+1)/s
b2=L*R/s**2
def sub(e):
    return z.cancel(z.Poly(z.expand(e),B).as_expr().subs({B**2:b2,A:av,C:cv}))
eq(av*cv-b2,k)
lminus=L/s
lplus=(3+t*t-4*k)/s
adj=(hv.T*M.adjugate()*hv)[0]
eq(sub(adj.subs(lam,0)),4*b2)
eq(sub(adj.subs(lam,lminus)),0)
eq(sub(adj.subs(lam,lplus)),8*(2*k-1)**3/s)
eq(sub(M.det().subs(lam,lminus)),0)
eq(sub(M.det().subs(lam,lplus)),0)
G=M.subs(lam,lminus)
den=sub(A*A*G[2,2]-2*A*C*G[0,2]+C*C*G[0,0])
eq(den,-8*t*t*(2*k-1)*(1+2*k*t*t)*R/s**3)
eq(sub(G[0,0]*G[2,2]-G[0,2]**2)/den,L/(1+2*k*t*t))
eq(sub(z.trace(J*G)),(8*k*t*t+4*k-3*t*t-1)/(2*s))
eq(sub((hv.T*J*G*J*hv)[0]),(4*k*k*t*t+4*k*k-k*t*t-3*k+1)/(2*s))
eq(1+2*k*t*t-L,(1-2*k)*t*t)
H=z.symbols("H")
eq(2*(l*l+(r-1)*H)**2+8*r*l*l*H,2*(l*l+(3*r-1)*H)**2+8*r*(1-2*r)*H**2)
kv=(25*u-1)/(52*u)
mu=z.Rational(24,25)
eq(((1+(4*k-1)*u)/(1+2*k*u)).subs(k,kv),mu)
tau=(8*k*u+4*k-3*u-1)/(2*(1+u))
g=(4*k*k*u+4*k*k-k*u-3*k+1)/(2*(1+u))
aa=-z.Rational(2,5)
expr=((tau-mu*k+2*aa**2*k)**2-8*aa**2*(g-mu*k*k)).subs(k,kv)
eq(expr,(5625*u*u-7750*u+81)/(422500*u*u))
D=7750**2-4*5625*81
assert D==2**10*5**4*7*13==58240000 and math.isqrt(D)**2!=D
print("PASS: dependent classification, Gram pencil and adjugate, coefficient mu, translated rank-one obstruction")
