#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb, exp, pi, asin, sqrt

def mul(a,b):
 out=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b): out[i+j]+=x*y
 return out

def integral(poly,lo,hi):
 return sum(c*(F(hi)**(k+1)-F(lo)**(k+1))/(k+1) for k,c in enumerate(poly))

def shift_one(poly):
 out=[F(0)]*len(poly)
 for k,c in enumerate(poly):
  for j in range(k+1): out[j]+=c*comb(k,j)
 return out

def main():
 phi=[F(1),F(0),F(-3),F(0),F(3),F(0),F(-1)]
 phi_prime=[F(0),F(-6),F(0),F(12),F(0),F(-6)]
 c0=integral(mul(phi,phi),-1,1)
 c1=integral(mul(shift_one(phi),phi),-1,0)
 energy=integral(mul(phi_prime,phi_prime),-1,1)
 assert c0==F(2048,3003) and c1==F(673,8580) and energy==F(1024,385)
 sigma11=2*(c0-c1)/energy; sigma12=c0/energy; sigma22=2*c0/energy
 assert (sigma11,sigma12,sigma22)==(F(12083,26624),F(10,39),F(20,39))
 det=sigma11*sigma22-sigma12*sigma12
 assert det==F(130045,778752)
 inv11,inv12,inv22=sigma22/det,-sigma12/det,sigma11/det
 corners=[(F(1),F(1,7)),(F(1),F(19,14)),(F(4,3),F(1,7)),(F(4,3),F(19,14))]
 qvals=[inv11*x*x+2*inv12*x*y+inv22*y*y for x,y in corners]
 qmax=max(qvals)
 assert qmax==F(376977133,76466460)
 area=F(17,42)
 p_rect=float(area)/(2*pi*sqrt(float(det)))*exp(-float(qmax)/2)
 assert .01339<p_rect<.01342
 q_rect=1-p_rect/sqrt(2)
 assert .99050<q_rect<.99055

 # Stronger marginal-tail union bound:
 # P(X1>1,X2<2) >= P(X1>1)-P(X2>=2).
 # Mills: x/(x^2+1)*phi(x) <= P(Z>x) <= phi(x)/x for x>0.
 a=1/sqrt(float(sigma11))
 b=2/sqrt(float(sigma22))
 normal_density=lambda x: exp(-x*x/2)/sqrt(2*pi)
 p_mills=normal_density(a)*a/(a*a+1)-normal_density(b)/b
 assert .0585<p_mills<.0586
 q_mills=1-p_mills/sqrt(2)
 assert .9585<q_mills<.9587

 # A stronger rational threshold m=7/10 improves the marginal-tail bound.
 m=F(7,10)
 a07=float(m)/sqrt(float(sigma11))
 b07=float(2*m)/sqrt(float(sigma22))
 p_mills_07=normal_density(a07)*a07/(a07*a07+1)-normal_density(b07)/b07
 assert .085<p_mills_07<.087
 q_mills_07=1-p_mills_07/sqrt(2)
 assert .938<q_mills_07<.940

 trace=sigma11+sigma22
 disc=sqrt(float((sigma11-sigma22)**2+4*sigma12**2))
 lmin=(float(trace)-disc)/2
 p_old=1/(10*pi*sqrt(float(det)))*exp(-169/(200*lmin))
 assert .00182<p_old<.00184
 rho=sqrt(float(F(10240,36249)))
 p_zero=.25-asin(rho)/(2*pi)
 q_zero=1-p_zero/sqrt(2)
 assert .1608<p_zero<.1609 and .8862<q_zero<.8864
 print('PASS: exact phi3 integrals, covariance, determinant, corner maximum,')
 print('      improved m=1 rectangle and Mills-union bounds, and m=0 sign formula')
 print(f'm=1 rectangle p bound: {p_rect:.12g}; expected Q bound: {q_rect:.12g}')
 print(f'm=1 Mills-union p bound: {p_mills:.12g}; expected Q bound: {q_mills:.12g}')

if __name__=='__main__': main()
