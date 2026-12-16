"""Exact scalar guards for the quartic-prior unrestricted growth bound."""
from fractions import Fraction as F
from math import comb, factorial
# Positive derivative numerator of N/P in y=x^2, via Bernstein basis.
P=[10,0,-3,0,2]; N=[0,16,0,-17,0,10]
def deriv(p): return [i*p[i] for i in range(1,len(p))]
def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z
v=[a-b for a,b in zip(mul(deriv(N),P),mul(N,deriv(P)))]
assert v==[160,0,-462,0,455,0,-56,0,20]
w=v[::2]; bern=[sum(F(w[j]*comb(i,j),comb(4,j)) for j in range(i+1)) for i in range(5)]
assert bern==[160,F(89,2),F(29,6),27,117] and min(bern)>0
# Small-q inequality, using the Borel curvature bound 2/25 proved in
# renewal_beta_small_114.py. phi_min=71/80; 1-phi >= (2/5)delta^2.
Q=F(5,64); d0=(1+Q)/2; h=F(1,4)+Q/(6*(1-Q)); C=F(71,80)/(6*d0)-h
A=F(71,80)*(1-Q)/(6*d0*d0); K=F(2,25)+F(1,15)
assert C>0 and Q**4*A*A < 4*K*Q*Q*C
# Uniform analytic tail using normalized weights p>=.1, q<=4 and radius >=.178.
p=F(1,10); u0=F(19999,20000); u1=F(3,200); z=F(22,125)
assert u1*u1/(2*p)+(1-u0)/p < F(89,500)-z
assert 8*20000*67*41*z*z/2 < 7000000
assert F(7000000)*F(125,132)**641 < F(5,10**9)
assert F(630170015,10**9)+F(5,10**9)==F(630170020,10**9)
print('PASS: derivative Bernstein positivity, small-q discriminant, uniform characteristic and degree-640 tail guards')
# Sharpen the balanced crossover bracket with A49's Q(7/25)<136.
D=320;z=F(1,4);a=list(range(2*D+1));T=F(1,2)
for L in range(2,D+1):
    T+=2*F(a[1],factorial(L))*z**L
    if L==D:break
    b=[0]*(len(a)-2);pref=0
    for i in range(1,len(b)):
        pref+=a[i];b[i]=i*a[i+2]+L*pref
    a=b
E=272*(z/F(7,25))**(D+1)
lo=F(63016970363,10**11);hi=F(63016970364,10**11)
assert lo<T and T+E<hi
assert F(630170020,10**9)-lo < F(32,10**8)
print('PASS: .63016970363 < t_c < .63016970364; high-threshold gap < 3.2e-7')
