"""Scalar replay for the local projection/coclique/least eigenvalue deductions."""
import sympy as s
t,r=s.symbols("t r", positive=True)
h=t*(1+t*r)/(1+r); H=h+t; e=t*t-h; d=1+r*H
k=t*d+h-1; N=t*h+e; v=1+k+t*k+N
c=1+r*t; lam=(1-r)*e; a0=h-1; l0=h+t-2
def check(x):
    assert s.cancel(x)==0,x
check(k+1-c*H)
check(N-t-(t-1)*H)
check(v-(1+r)*H*H)
check(k*e-N*a0)
check(v*h-(k+1)*(N+h))
check(r*r*e-(d-1)+2*r*t)
check(h*h+(d-1)*h-d*t*t)
check((1-r)*(a0-t+1)-r*lam)
U0=a0-r*lam+c
check(r*r*e*a0-((t-1)*k+(l0+c)*(t-1-l0)))
check(r*e*a0-(r*(t-1)*N+(t-1-a0)*U0))
check(l0*e+r*e*a0-((t-1)*N-(1+r)*e))
a,b=s.symbols("a b")
U=a-r*b+c; V=(1-r)*(a-t+1)-r*b
check(U+r*r*(t-1-a-b)-t*(1+r)-(1+r)*V)
check(((t-1-a-b)*U).subs(b,(1-r)*(a-t+1)/r)-(t-1-a)*(a+t/r+1))
ell=-r*(a+1)-1
check((ell+c)*(t-1-ell)/r**2-(t-1-a)*(a+t/r+1))
print("all local projection, principal-line, coclique and coupled-spectrum identities verified")
