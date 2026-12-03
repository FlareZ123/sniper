#!/usr/bin/env python3
"""Exact covariance and cyclotomic rational-mark classification for 201 walks."""
from itertools import product
import sympy as s
u,w,x,y,v,t,c,z=s.symbols('u w x y v t c z', positive=True)
D=u*u+3*u+1
p=u**3*(u+2)**2/D
lam=(u+1)*D
S=x/(x-1);R=v*w*x*y/(y-w*x)
F=t*S+t*t*(v*y+R)*S/(1-t*(1+R))
Den=1-t*(1+R)
N=(t*S-1)*Den+t*t*(v*y+R)*S
sub={x:D/(u*(u+2)),y:w*D/u,v:p/w,t:1/lam}
check=lambda E:s.factor(E.subs(sub,simultaneous=True))
assert check(F)==1
assert check(Den)==u*(u+2)**2/((u+1)**2*D)
for i in [x,y]:assert check(i*s.diff(N,i))==0
H=s.Matrix([[check(j*s.diff(i*s.diff(N,i),j)/Den) for j in [x,y]] for i in [x,y]])
assert H==s.Matrix([[2*u*(u+2)**2/(u+1),-u*(u+2)**2/(u+1)**2],[-u*(u+2)**2/(u+1)**2,2*u*(u+2)/(u+1)**2]])
assert s.cancel(H[0,1]**2/(H[0,0]*H[1,1])-(u+2)/(4*(u+1)))==0
assert check(t*s.diff(N,t)/Den)==(u+1)*(u+3)/(u+2)
print('PASS: exact return-block mass, means, covariance, duration',flush=True)
# If beta=pi/angle is rational, then c=2 cos(2 angle) has degree <=5
# for rational product mark. Bound phi(n)<=10 by the allowed prime powers.
orders=[]
for a,b,d,e,f in product(range(5),range(3),range(2),range(2),range(2)):
    n=2**a*3**b*5**d*7**e*11**f
    if s.totient(n)>10:continue
    ks=[k for k in range(1,n) if 4*k>n and 3*k<n and s.gcd(k,n)==1]
    if ks:orders.append((n,ks))
assert sorted(orders)==[(7,[2]),(10,[3]),(11,[3]),(15,[4]),(16,[5]),(18,[5]),(22,[7]),(24,[7])]
q=s.factor(p.subs(u,-c/(1+c)))
assert s.cancel(q-c**3*(c+2)**2/((c+1)**3*(c*c+c-1)))==0
P,Q=s.fraction(q)
for n,ks in sorted(orders):
    g=s.Poly(s.resultant(s.cyclotomic_poly(n,z),z*z-c*z+1,z),c).sqf_part().monic()
    assert g.degree()==s.totient(n)//2 and g.is_irreducible
    rr=(s.Poly(P,c)*s.invert(s.Poly(Q,c),g)).rem(g)
    if n==7:assert rr.as_expr()==1
    else:assert rr.degree()>0
    print(n,ks,g.as_expr(),rr.as_expr(),flush=True)
print('PASS: rational-angle classification for rational product marks',flush=True)
