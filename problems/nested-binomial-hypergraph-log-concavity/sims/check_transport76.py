#!/usr/bin/env python3
"""Exact rational certificate for seven-mode weighted transport, no floats.
Proof: weighted diagonal propagation + a finite rational enclosure of elementary functions.
"""
from fractions import Fraction as Q
from math import comb, isqrt
from collections import defaultdict
D,N0,J=7,768,72
# Bounds on cos((2j+1)pi/7); rational verification by Taylor below.
CLO=[Q(900968867,10**9),Q(222520933,10**9),Q(-623489802,10**9),Q(-1),Q(-623489802,10**9),Q(222520933,10**9),Q(900968867,10**9)]
CHI=[Q(900968868,10**9),Q(222520935,10**9),Q(-623489801,10**9),Q(-1),Q(-623489801,10**9),Q(222520935,10**9),Q(900968868,10**9)]
# c3=cos(3pi/7) actually 0.222520933956; c5=-0.623489801859.
PI_LO,PI_HI=Q(314159265358979323846,10**20),Q(314159265358979323847,10**20)

def atan_bounds(n):
 a=sum(Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(32)); b=a+Q(1,65*n**65)
 return a,b

def trig_bounds(x):
 # fixed nonnegative x<=pi: alternating tail after 20 terms
 y=Q(1);total=y
 for k in range(1,21):y*= -x*x/Q((2*k-1)*2*k);total+=y
 return total-abs(y),total+abs(y)

def check_trig():
 a,b=atan_bounds(5);c,d=atan_bounds(239)
 assert PI_LO<16*a-4*d<16*b-4*c<PI_HI
 for j in range(3):
  lo,_=trig_bounds(PI_HI*(2*j+1)/7); _,hi=trig_bounds(PI_LO*(2*j+1)/7)
  assert CLO[j]<lo<hi<CHI[j]

def sqrt_up(x):
 assert x>=0
 S=1<<40
 return Q(isqrt(x.numerator*S*S//x.denominator)+1,S)

def exp_upper(x):
 assert 0<=x<1
 t=s=Q(1)
 for i in range(1,21):t*=x/i;s+=t
 return s+2*t*x/21

def exp_neg_upper(x):
 assert x>=0
 return (1+x/64)**(-64)

def upper_chord(c,a,b):
 return max(1-2*c*a+a*a,1-2*c*b+b*b)

def lower_chord(c,a,b):
 t=max(a,min(b,c));return 1-2*c*t+t*t

def node(j):
 v=Q(103438*j+44330,100000);a=Q(900969,1000000)*v-Q(6,7)
 return v,a

def residual_check():
 def clean(p):return {k:v for k,v in p.items() if v}
 def plus(*ps):
  o=defaultdict(int)
  for p in ps:
   for k,v in p.items():o[k]+=v
  return clean(o)
 def times(p,q):
  o=defaultdict(int)
  for (i,j),v in p.items():
   for (k,l),w in q.items():o[i+k,j+l]+=v*w
  return clean(o)
 def der(p):return {(i,j-1):v*j for (i,j),v in p.items() if j}
 p=q={(0,0):1}
 for l in range(7):
  def step(u,a):return plus(times({(0,1):2,(0,2):-2},der(u)),times(plus(a,{(0,1):2*l}),u))
  p=step(p,{(0,0):-6,(1,1):14,(0,1):-6});q=step(q,{(0,0):-6,(1,0):14,(0,1):-6})
 lhs=plus(p,times({(0,7):-1},q))
 rows=[(5,[235298]),(4,[-168070,-504210,-168070]),(3,[103243,225694,518616,225694,103243]),(2,[-47334,-79233,-155036,-242844,-155036,-79233,-47334]),(1,[14413,16730,33663,37968,64344,37968,33663,16730,14413]),(0,[-2187,-1419,-3621,-2853,-5040,-5040,-5040,-2853,-3621,-1419,-2187])]
 rhs=times(times({(0,0):1,(0,1):1},{(0,k):(-1)**k*comb(3,k) for k in range(4)}),{(i,i+j):128*v for i,row in rows for j,v in enumerate(row)})
 assert lhs==rhs
 assert [Q(sum(abs(v) for v in row),235298) for i,row in rows]==[1,Q(25,7),5,Q(1175,343),Q(2754,2401),Q(360,2401)]

def transport():
 check_trig();residual_check()
 v,a=node(J)
 assert v/(1+a/N0)>68 and v/(N0+a)<Q(1,10)
 rows=[1,Q(25,7),5,Q(1175,343),Q(2754,2401),Q(360,2401)]
 C=Q(9,4)
 assert 2*sum(Q(c)/68**i for i,c in enumerate(rows))/(1-Q(6,N0))<C
 z0=Q(1,50)
 Z=Q(3,50)
 assert (1+z0)*exp_upper(C*(Q(1,68)+Q(1,N0)))-1<Z
 a=Q(1,6)
 small=2*Z
 for j in range(1,6):
  q2=upper_chord(CLO[j],a,a)/lower_chord(CHI[0],a,a)
  small+=Z*q2*q2*sqrt_up(q2)
 assert small<Q(3,2)
 worst=Q(0);which=0
 cells=1536
 for i in range(cells//6,cells):
  a,b=Q(i,cells),Q(i+1,cells); s=3*a/4
  total=2*Z
  for j in range(1,6):
   q2=upper_chord(CLO[j],b,b)/lower_chord(CHI[0],b,b)
   weight=q2*q2*sqrt_up(q2)
   gamma=(D*N0-1)*(CLO[0]-CHI[j])*(1+s)/(upper_chord(CLO[j],s,b)*upper_chord(CLO[0],s,b))
   assert gamma>0
   length=a/4
   e=exp_neg_upper(gamma*(length*(1-b)+length*length/2))
   integ=min(b/4,sqrt_up(PI_HI/(2*gamma)))
   if b<1:integ=min(integ,1/(gamma*(1-b)))
   F=(1+Z)*C*(1+s*s)/(N0*s*s)
   total+=weight*(Z*e+F*integ)
  if total>worst:worst,which=total,i
  assert total<Q(3,2),(i,float(total))
 print('weighted transport PASS: 1280 rational cells, error < 3/2; max ceiling', (worst*100000).__ceil__(), '/100000 at cell',which)

def lower_powers():
 assert (2*CLO[0]-1)/2>Q(2,5)
 for k,smax,rmax,ratio in [(6,Q(60,768),Q(12,100),Q(7,10)),(5,Q(44,768),Q(14,100),Q(45,100)),(4,Q(34,768),Q(18,100),Q(27,100))]:
  assert smax**k<rmax**7 and smax**(7-k)<ratio**7
  assert 7*(CLO[0]-rmax/2)-k*ratio/(1-smax)>Q(2,5)*(7-k)
 assert Q(1,32)**3<Q(23,100)**7
 assert Q(1,32)**4<Q(15,100)**7
 assert 7*(CLO[0]-Q(23,200))-3*Q(15,100)/(1-Q(1,32))>Q(3,2)
 assert Q(1,32)**3>Q(3,100)**7
 assert Q(8,5)-Q(3,1000)/Q(3,100)>=Q(3,2)
 assert 7*(2*CLO[0]-1)/2>Q(14,5)
 assert sqrt_up(Q(7))*(2*PI_HI)**3/Q(3,4)**6<4000
 assert sqrt_up(Q(7))*(2*PI_HI)**3/Q(43,100)**6<110000
 assert 1-CHI[0]**2>Q(43,100)**2
 def eminus(x):
  t=s=Q(1)
  for i in range(1,129):t*=x/i;s+=t
  return 1/s
 coeff=[(21,Q(2,5)),(175,Q(4,5)),(735,Q(6,5)),(16240,Q(3,2)),(2484,Q(14,5))]
 for xi,C in [(68,4000),(192,110000)]:
  assert xi*min(a for _,a in coeff)>3
  upper=C*xi**3*sum(c*eminus(a*xi) for c,a in coeff)
  assert upper<Q(1,10)
 print('lower signed-power bounds PASS: < M/10')

if __name__=='__main__':transport();lower_powers()
