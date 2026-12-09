"""Independent exact diagnostic for rational-marker pole proof (not a premise)."""
from fractions import Fraction as Q
from math import prod
import sympy as sp

q=Q(1,2)
def poch(a,n):
    return prod(1-a*q**j for j in range(n))
for m in range(1,17):
    r=q**(-m);s=Q(3);u=q/(r*s)
    U=sum(q**j*poch(r,j)**3/(poch(q,j)*poch(q*r/s,j)*poch(q*r/u,j)) for j in range(m+1))
    rhs=poch(q/s,m)**2/(poch(q*r/s,m)*poch(u,m))
    assert U==rhs and U!=0
print('Exact terminating 3phi2 noncancellation: m=1..16 PASS')
q,z,v=sp.symbols('q z v');K=1+q;t=q/K**2
vz=K*(1-z/q)/(1-z);zz=q*(v-K)/(q*v-K)
assert sp.cancel(vz.subs(z,zz)-v)==0
assert sp.cancel(vz.subs(z,q*z)-1/(1-t*vz))==0
assert sp.cancel(zz.subs(q,1/q)-1/zz)==0
print('Mobius inversion, conjugacy and reciprocal identity PASS')
