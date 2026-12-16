#!/usr/bin/env python3
"""Exact scalar minimizations for center-congestion rank and displacement bounds."""
from fractions import Fraction as F
A=[F(11,200),F(3,2000),F(3,50000),F(3,1000000)]
B=[F(59,100),F(201,1000),F(3,25),F(43,500)]
PS=[2,6,10,14]

def coeff(H,l):
 y=F(1,H);l=F(l)
 C=y+F(8,25)*(1+y)/l
 b=(l*l*(1+l*l)/(1-l*l)**2-l*l)/2
 c=l**3/8*(16*l**4*(1+l**4)/(1-l**4)**3+12*l**4/(1-l**4)**2+2/(1-l**4))
 D2=25*l/32+625*b*y/256+15625*c*y*y/2048
 a=(25*l/8)**5/480
 return y,C,[D2,a,a*l**4,a*l**8/(1-l**4)]

def minquad(a,b,c):
 assert c>=0
 z=F(0) if b>=0 else F(1) if b+2*c<=0 else -b/(2*c)
 return a+b*z+c*z*z,z

def moments(x,y,D):
 K0=sum(d*((x+4*y)**p*a+(4*a+3*b)*y*(1+4*y)**p) for p,d,a,b in zip(PS,D,A,B))
 K1=sum(d*(x+4*y)**p*b for p,d,b in zip(PS,D,B))
 return K0,K1

def rank_margin(H,N,l):
 y,C,D=coeff(H,l);N=F(N);vals=[]
 for x in [F(0),F(1)]:
  K0,K1=moments(x,y,D)
  vals.append(minquad(N/2+3*x/8-3*y/4-3*C-K0,N/2-3*x/4+3*y/4+C-K1,3*x/8)[0])
 return min(vals)

def diag_margin(H,a,l,g):
 y,C,D=coeff(H,l);a,l,g=map(F,(a,l,g));vals=[]
 for xi in [F(0),F(1)]:
  K0,K1=moments(xi,y,D)
  d0=F(1,2)+xi*7/8-y*5/4-C-K0-g*a
  dx=-xi+y/2-2*C+g;dz=F(1,2)-3*xi/4+3*y/4+C-K1
  ex=xi/2;ez=3*xi/8
  vals += [minquad(d0+dx+ex,dz,ez)[0],minquad(d0+dz+ez,dx,ex)[0],minquad(d0+dz+ez,dx-dz-2*ez,ex+ez)[0]]
  if xi>0:
   x=-dx/(2*ex);z=-dz/(2*ez)
   if 0<=x<=1 and 0<=z<=1 and x+z>=1:vals.append(d0+dx*x+dz*z+ex*x*x+ez*z*z)
 return min(vals)

RANK=[(100,F(227,100),F(923,1000)),(200,F(213,100),F(943,1000)),(500,F(204,100),F(959,1000)),(1000,F(2004,1000),F(967,1000)),(2000,F(1983,1000),F(973,1000)),(5000,F(1968,1000),F(489,500)),(10000,F(1962,1000),F(49,50)),(20000,F(196,100),F(981,1000)),(100000,F(1957,1000),F(491,500))]
DIAG=[(100,F(1,2),F(766,1000),F(1656,1000)),(200,F(535,1000),F(808,1000),F(1555,1000)),(500,F(559,1000),F(843,1000),F(148,100)),(1000,F(568,1000),F(859,1000),F(1448,1000)),(2000,F(573,1000),F(869,1000),F(1428,1000)),(5000,F(576,1000),F(876,1000),F(1415,1000)),(10000,F(578,1000),F(878,1000),F(141,100)),(100000,F(579,1000),F(88,100),F(1405,1000))]
if __name__=='__main__':
 for H,N,l in RANK:
  m=rank_margin(H,N,l);assert m>0,(H,N,l,m);print('rank',H,N,l,float(m))
 for H,a,l,g in DIAG:
  m=diag_margin(H,a,l,g);assert m>0,(H,a,l,g,m);print('diag',H,a,l,g,float(m))
 print('PASS 17 exact scalar minimization cases')

# Exact finite-to-infinite corollary: n+binom(m,2)<C*Delta.
if __name__=='__main__':
 expected=[F(520057,209800),F(60208,26159),F(34000,15561),F(488475,228308),F(7612737,3602488),F(233577,111440),F(1855071,888490),F(7372019,3540990)]
 rounded=[F(2479,1000),F(2302,1000),F(2185,1000),F(2140,1000),F(2114,1000),F(2096,1000),F(2088,1000),F(2082,1000)]
 ranks={H:N for H,N,l in RANK}
 for (H,a,l,g),C0,C1 in zip(DIAG,expected,rounded):
  N=ranks[H]
  x=(2*(N-1)+2*g*a)/(N-1+2*g)
  C=max(1/a,N/x)
  assert a<x<1 and C==C0 and C<=C1
  assert all(C*t*(2-t)-(2-2*g*a)-(2*g-1)*t>=0 for t in (a,x))
  print('displacement cutoff',H,C,C1)
 assert F(2479,1000)*115>=283
 print('PASS 8 exact finite-to-infinite cutoff constants')

if __name__=='__main__':
 small=[
 (16,'3.650','.765','.308','.517','2.717','4.232'),
 (20,'3.320','.799','.342','.562','2.428','3.782'),
 (30,'2.890','.860','.397','.632','2.070','3.214'),
 (40,'2.680','.880','.430','.673','1.924','2.955'),
 (50,'2.550','.890','.452','.701','1.836','2.798'),
 (60,'2.460','.900','.468','.721','1.778','2.692'),
 (70,'2.400','.910','.480','.736','1.735','2.618'),
 (80,'2.350','.915','.489','.748','1.703','2.561'),
 (90,'2.310','.920','.497','.757','1.678','2.514')]
 for H,N,L,a,l,g,C1 in small:
  N,L,a,l,g,C1=map(F,(N,L,a,l,g,C1))
  assert rank_margin(H,N,L)>0 and diag_margin(H,a,l,g)>0
  x=(2*(N-1)+2*g*a)/(N-1+2*g)
  C=max(1/a,N/x)
  assert a<x<1 and C<=C1
  print('moderate-row',H,'rank',N,'diagonal',a,'cutoff',C1)
 print('PASS 18 moderate-row scalar minima and 9 displacement constants')
