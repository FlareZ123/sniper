"""Exact rational-function identities for the seven-minimum hexagon bound."""
import sympy as s
p,U,v=s.symbols('p U v')
q=(1-U*p)/(U+p)
T=U**2;k=2*T/(1+T)
h=2*U*p**2/(1+p**2);l=U*p*(1-p**2)/(1+p**2)-p*q
N=U*(U**2-3)*(U**2+1)+p*(3*U**4+2*U**2-1)+U*p**2*(2*U**4-4*U**2-2)+4*U**4*p**3
def check(a,b):
    assert s.cancel(a-b)==0
check(2*l*k*p-h*(1-k*k*p*p),2*U*p*p*N/((U+p)*(1+U*U)**2*(1+p*p)))
check(s.diff(p*(1+p*p)/(1+k*k*p*p),p),(1+(3-k*k)*p*p+k*k*p**4)/(1+k*k*p*p)**2)
check((k**3*p*(1+p*p)/(U*(1+k*k*p*p))).subs(p,1/U),8*T/(T*T+6*T+1))
check((T*T+6*T+1)-8*T,(T-1)**2)
H=2*v*U*U/(1+U*U);J=2*U*v*v/(1+v*v)
check(H*H/J,2*U**3*(1+v*v)/(1+U*U)**2)
check((1+U*U)**3-8*U**3,(U-1)**2*((1+U*U)**2+2*U*(1+U*U)+4*U*U))
print('Six exact rational-function identities verified')
