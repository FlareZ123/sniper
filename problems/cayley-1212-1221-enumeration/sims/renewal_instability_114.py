"""Exact rational sign certificate for symmetry breaking at the balanced crossover.
Uses the A49 certified Q(7/25)<136 tail bound.
"""
from fractions import Fraction as F
from math import factorial

N=350
a=list(range(2*N+1)); u=[0]*len(a); v=[0]*len(a)
q=F(1,4); z=F(1,6)
TC=3*z; M=3*z; H=F(0); C=z; V=3*z/4
for m in range(N-1):
    L=m+2; base=q**L/factorial(L)
    A=a[1]*base; U=u[1]*base; T=v[1]*base
    TC+=2*A; M+=2*L*A; H+=F(4,9)*L*(L-1)*A
    C+=F(2,3)*L*U; V+=T/2
    if m==N-2: break
    aa=[0]*(len(a)-2); uu=[0]*len(aa); vv=[0]*len(aa)
    pa=pu=pv=0
    for i in range(1,len(aa)):
        pa+=a[i]; pu+=u[i]; pv+=v[i]
        aa[i]=i*a[i+2]+(m+2)*pa
        uu[i]=i*(u[i+2]-a[i+2])+(m+2)*(pu+pa)
        vv[i]=i*(v[i+2]-2*u[i+2]+a[i+2])+(m+2)*(pv+2*pu+pa)
        assert abs(uu[i]) <= (m+1)*aa[i]
        assert 0 <= vv[i] <= (m+1)**2*aa[i]
    a,u,v=aa,uu,vv
# L^2 (25/28)^L decreases for L>=N+1.
r=F(25,28)
assert r*F((N+2)**2,(N+1)**2)<1
E=136*(N+1)**2*r**(N+1)
assert E<F(1,10**9)
# |C-C_N| <= (2/3)E, M-M_N <= 2E, H,V are increasing.
mlo,mhi=F(98600,100000),F(98601,100000)
clo,chi=F(2162,100000),F(2164,100000)
hlo,vlo=F(58308,100000),F(19103,100000)
assert mlo<M and M+2*E<mhi
assert clo<C-F(2,3)*E and C+F(2,3)*E<chi
assert H>hlo and V>vlo
assert mlo/2-chi>0
assert hlo-(mhi/2-clo)**2/(2*vlo)>F(1,1000)
assert mhi*mhi/(2*vlo)<3
# Triangular logarithmic perturbation of length 200 has energy quotient 12/200^2.
assert F(1,1000)>F(3*12,200**2)
assert F(630169,1000000)<TC and TC+2*E<F(630171,1000000)
print('PASS: M in (.98600,.98601), C in (.02162,.02164), H>.58308, V>.19103')
print('PASS: curvature margin >1/1000; derivative penalty <3; log-triangle length 200')
print('PASS: exact 350-degree moments and analytic weighted tail <1e-9')
