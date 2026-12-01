#!/usr/bin/env python3
"""Independent rational scalar certificate for Agent45's local sextic support.
No high-degree Bernstein expansion or external libraries."""
from fractions import Fraction as Q
from math import comb
lo,hi=Q(725,1000),Q(739,1000)
e=Q(3,1000); k=450; h=(1-lo)**6
Bmin=Q(63999,1000); Cmin=Q(64)
assert 64-h>Bmin
Amax=Q(1333,50); Amin=Q(131,5)
assert 32/(1+lo**5)<Amax
assert (32-(1-lo)**5)/(1+hi**5)>Amin
Lmax=Q(6011,1000)
assert k*(1-lo**6)/(64-h)<Lmax
Fmax=Q(122775,10**6)
assert (64+2*h)/(243*(2+lo**6))<Fmax
samples=[[1254321,1254321,113832],[370496,1225863,370496],[113832,1254321,1254321]]
controls=[list(map(Q,samples[0])),[2*Q(samples[1][i])-Q(samples[0][i]+samples[2][i],2) for i in range(3)],list(map(Q,samples[2]))]
mdmin=Q(569,10**6);mdmax=Q(12544,10**6)
assert all(mdmin<x/10**8<mdmax for row in controls for x in row)
R=Q(3933711,10**8)
traces=[sum(r) for r in samples]
assert R*Q(2,3)==Q(traces[0],10**8)==Q(traces[2],10**8)
assert R/2-Q(traces[1],10**8)==Q(1,2*10**8)
# R*Z2-trace(M)=4 theta(1-theta)*(1/(2*10**8)) >=0.
assert h*R*Q(2,3)/Cmin<mdmin
dnorm=Q(1,2800)
assert mdmax*R/Bmin**2<dnorm**2
assert e*(Lmax*Q(2,3)+k*k*e*mdmax/Bmin)<Q(1,80)
ct=Q(247,2000)
assert (ct/Q(3,25))**5>Q(80,79)**11
Umax=Q(99,10)
assert k*k*R/(15*Cmin)+ct/3*(Lmax+k*k*e*dnorm)**2<Umax
assert e*e*Umax*Q(2,3)<Q(1,10000)
for j in range(3,7):
 assert Amax*comb(6,j)*Q(1,3)**(6-j)<k*comb(6,j-1)*Q(1,3)**(7-j)
Qmax=(Amax*Q(15,81)-k*Q(6,243)
      +e*(k*Q(15,81)-Amin*Q(20,27))*Q(1,3)
      +e**3*(k*Q(15,9)-Amin*2)*Q(2,3)**3
      +k*e**5*Q(2,3)**5)
f=Q(50011,10000)
assert f>sum(Q(comb(5,i),10000**(i-1)) for i in range(1,6))
assert Qmax+Fmax*f*Umax<0
def padd(a,b):
 c=[Q(0)]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=x
 return c
def pmul(a,b):
 c=[Q(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
S2=[Q(2,3),Q(-2,3),Q(2,3),Q(0)]
S3=[v/9 for v in pmul(pmul([1,1],[1,-2]),[-2,1])]
for sign in [-1,1]:
 p=padd(S2,[3*sign*x for x in S3]);ctrl=[sum(p[j]*Q(comb(i,j),comb(3,j)) for j in range(i+1)) for i in range(4)]
 assert min(ctrl)>=0,(p,ctrl)
print('PASS independent scalar envelope; Q/Z2 <=',Qmax,float(Qmax))
print('U/Z2 <',Umax,'F0 <',Fmax,'strict margin per Z2',Qmax+Fmax*f*Umax,float(Qmax+Fmax*f*Umax))
