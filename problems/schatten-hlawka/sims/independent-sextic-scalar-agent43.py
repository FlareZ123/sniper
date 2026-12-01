#!/usr/bin/env python3
"""Short rational proof of scalar local strictness and interface checks.
No high-degree multivariate Bernstein tests. All estimates are rational."""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import hashlib,json

def run(template):
 b=Path(template).read_bytes();assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()=='9e8c23dd10d635ac67f7b3002fe0497d279882e5'
 m=json.loads(b)['M'];assert m==[[[1254321,194666,-66677],[194666,1254321,-66677],[-66677,-66677,113832]],[[370496,80664,-115344],[80664,1225863,80664],[-115344,80664,370496]],[[113832,-66677,-66677],[-66677,1254321,194666],[-66677,194666,1254321]]]
 lo=Q(725,1000);hi=Q(739,1000);e=Q(3,1000);k=450
 Alo=Q(26);Ahi=Q(2666,100);Blo=Q(63999,1000);Dhi=Q(6011,1000);Fhi=Q(123,1000)
 assert (32-(1-lo)**5)/(1+hi**5)>Alo and 32/(1+lo**5)<Ahi
 assert 64-(1-lo)**6>Blo and k*(1-lo**6)/(64-(1-lo)**6)<Dhi
 assert (64+2*(1-lo)**6)/(243*(2+lo**6))<Fhi
 a,b,c=1254322,-2394811,1254321
 assert 4*a*c-b*b>0 and max(c,a+b+c)<1255000
 assert 9*(4*12648*139369-12648**2)>0 and 9*139369<1255000
 T=Q(3933714,10**8);dot=Q(1140489,10**8);assert 570245<1140489
 L=k*k*e;Mhi=Q(1255,100000)
 beta_bound=e*(Dhi*Q(2,3)+L*Mhi/Blo);assert beta_bound<Q(1,80)
 q=Ahi*Q(5,27)-Q(100,9)+(k*Q(15,81)-Alo*Q(20,27))*e/3
 for j in range(3,7):assert Ahi*comb(6,j)*Q(1,3)**(6-j)<k*comb(6,j-1)*Q(1,3)**(7-j)
 for j in range(4,8):q+=k*comb(6,j-1)*Q(1,3)**(7-j)*e**(j-2)*Q(2,3)**(j-2)
 u=Q(k*k,15)*T/64+Q(247,6000)*(Dhi**2+2*Dhi*L*dot/Blo+L**2*T**2*Q(2,3)/Blo**2)
 assert q<-Q(6108,1000) and u<Q(9843,1000) and e*e*u*Q(2,3)<Q(1,10000)
 assert (Q(247,2000)/Q(3,25))**5>Q(80,79)**11
 F=Q(50011,10000);assert F>sum(Q(comb(5,i),10000**(i-1)) for i in range(1,6))
 margin=-(q+Fhi*F*u);assert margin>Q(1,20)
 s6=lambda t:(2-t)**6/(243*(2+t**6))
 assert s6(lo)>Q(449,1000)**6 and s6(hi)<Q(444,1000)**6
 def root(x):
  den=10**14;L=0;H=den
  while Q(H,den)**6<x:H*=2
  while H-L>1:
   m=(H+L)//2
   if Q(m,den)**6<=x:L=m
   else:H=m
  return Q(L,den),Q(H,den)
 t=Q(732,1000);u0,u1=root(2+t**6);v0,v1=root(64+2*(1-t)**6);w0,w1=root(Q(3));w1*=2-t
 K0=Q(2304883,1000000);assert 6*u0-3*v1>0
 gap=(3-6*K0)*u1+3*K0*v0-w1;assert gap>0
 p_margin=Q(3**5,20*2*6*2**5);assert p_margin==Q(81,2560)
 assert s6(lo)<Q(45,100)**6
 r_margin=Q(55,100)*p_margin/4;assert r_margin>Q(1,250)
 print('PASS analytic local bounds: Q/S2 <=',q,'U/S2 <=',u,'strict margin',margin)
 print('PASS beta bound',beta_bound,'cyclic witness gap',gap,'P margin',p_margin,'quotient margin',r_margin)
if __name__=='__main__':
 import sys;run(sys.argv[1])
