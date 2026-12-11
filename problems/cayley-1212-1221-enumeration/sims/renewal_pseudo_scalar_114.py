"""Exact scalar guards for the k=3 pseudo-beta low-phase proof."""
from fractions import Fraction as F
from math import factorial
# Fixed-type A,B >=16/27, B/A<=2. Characteristic losses at u0=.9999,u1=.01.
Amin=F(16,27); u0=F(9999,10000); u1=F(1,100)
z0=F(3,20); z1=F(33,200)
assert F(1,6)-z1==F(1,600)
assert u1*u1/(2*Amin)+(1-u0)/Amin < F(1,600)
# Q(z1*s) <= C*a/D * (z1*s)^2/2; AB<=1, two orientations.
assert 10000*100*3*(2*z1)**2 < 400000
# Tail curvature using |p''|<=45 L^2 p.
N=350; r=z0/z1
assert r==F(10,11)
assert r*F((N+2)**2,(N+1)**2)<1
E=F(45,2)*400000*(N+1)**2*r**(N+1)
assert E<F(1,100)
# t0=3z0+2Q(3z0/2). Exact bracket using A49 Q(7/25)<136.
q=3*z0/2; a=list(range(2*N+1)); T=3*z0
for L in range(2,N+1):
    T+=2*F(a[1],factorial(L))*q**L
    if L==N:break
    b=[0]*(len(a)-2);pref=0
    for i in range(1,len(b)):
        pref+=a[i];b[i]=i*a[i+2]+L*pref
    a=b
E2=272*(q/F(7,25))**(N+1)
lo=F(0);hi=F(1)
# report six decimal bracket with exact rational comparisons
floor=T*10**6//1
lo=F(floor,10**6);hi=F(floor+1,10**6)
assert lo<T and T+E2<hi
print('PASS: characteristic reserve, uniform 400000 series bound, curvature tail <1/100')
print('PASS: t0 lies in',str(lo),str(hi))
