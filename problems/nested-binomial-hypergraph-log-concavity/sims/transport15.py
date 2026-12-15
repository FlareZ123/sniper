#!/usr/bin/env python3
"""Exact rational corrected-mode transport and lower-power inequalities."""
from fractions import Fraction as Q
from collections import defaultdict
from math import comb,isqrt
import sys
PARAM={8:(768,64,1026172,464343,923880,Q(1,8)),9:(768,71,1020600,468909,939693,Q(1,7)),10:(896,78,1016641,472738,951057,Q(1,8))}
Z0=Q(1,60); SCALE=1<<48

def up(x):return Q(-(-x.numerator*SCALE//x.denominator),SCALE)
def down(x):return -up(-x)
def sqrt_up(x):return Q(isqrt(x.numerator*SCALE*SCALE//x.denominator)+1,SCALE)
def atan_bounds(n):
 a=sum(Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(40));return a,a+Q(1,81*n**81)
a,b=atan_bounds(5);c,d=atan_bounds(239)
PI_LO,PI_HI=down(16*a-4*d),up(16*b-4*c)
def trig(x,sine):
 t=x if sine else Q(1);total=t
 for k in range(1,32):
  t*= -x*x/Q((2*k)*(2*k+1) if sine else (2*k-1)*2*k);total+=t
 return total-abs(t),total+abs(t)
def cos_bounds(d,j):
 u=min(2*j+1,2*d-2*j-1)
 if u==d:return Q(-1),Q(-1)
 return down(trig(PI_HI*u/d,False)[0]),up(trig(PI_LO*u/d,False)[1])
def sin_bounds(d,j):
 return down(trig(PI_LO*j/d,True)[0]),up(trig(PI_HI*j/d,True)[1])
def chord2(c,r):return 1-2*c*r+r*r
def exp_upper(x):
 assert 0<=x<1
 t=s=Q(1)
 for i in range(1,24):t*=x/i;s+=t
 return up(s+2*t*x/24)
def exp_neg_upper(x):
 assert x>=0
 return up((1+x/64)**(-64))
def exp_neg_sharp(x):
 t=s=Q(1)
 for i in range(1,300):t*=x/i;s+=t
 return 1/s

def node(d,j):
 N,J,slope,offset,c,rs=PARAM[d]
 V=Q(slope*j+offset,10**6);return V,Q(c,10**6)*V-Q(d-1,d)

def residual(d):
 def add(*ps):
  x=defaultdict(int)
  for p in ps:
   for k,v in p.items(): x[k]+=v
  return {k:v for k,v in x.items() if v}
 def mul(p,q):
  x=defaultdict(int)
  for (i,j),v in p.items():
   for (k,l),w in q.items():x[i+k,j+l]+=v*w
  return {k:v for k,v in x.items() if v}
 def der(p):return {(i,j-1):v*j for (i,j),v in p.items() if j}
 p=q={(0,0):1}
 for l in range(d):
  def step(u,a):return add(mul({(0,1):2,(0,2):-2},der(u)),mul(add(a,{(0,1):2*l}),u))
  p=step(p,{(0,0):-(d-1),(1,1):2*d,(0,1):-(d-1)})
  q=step(q,{(0,0):-(d-1),(1,0):2*d,(0,1):-(d-1)})
 lhs=add(p,mul({(0,d):-1},q))
 assert all(h<=d-2 for h,i in lhs)
 f=[1,-2,0,2,-1];rows=[]
 for h in range(d-2,-1,-1):
  poly=[lhs.get((h,i),0) for i in range(2*d+1)];r=[]
  for i in range(2*d+1-4):
   a=poly[i];r.append(a)
   for j,b in enumerate(f):poly[i+j]-=a*b
  assert not any(poly) and not any(r[:h])
  r=[Q(a,2**d) for a in r[h:]]
  while r and not r[-1]:r.pop()
  assert len(r)<=2*(d-2-h)+1
  rows.append(sum(abs(x) for x in r)/d**(d-1))
 assert rows[0]==Q(d*d-1,24)
 return rows

def signed_coeff(d):
 c=[1]
 for u in range(d):
  q=[0]*(len(c)+1)
  for i,x in enumerate(c):q[i]-=u*x;q[i+1]+=x
  c=q
 return c

def transport(d):
 N,J,sl,off,cu,rs=PARAM[d];p=Q(d-1,2)
 V,a=node(d,J);r0=V/(N+a);xi=N*r0
 assert 4*r0/3<rs and 0<a and N>=d
 cl,ch=zip(*(cos_bounds(d,j) for j in range(d)))
 sinlo,sinhi=sin_bounds(d,1)
 assert Q(cu,10**6)>ch[0] and d*V*sinhi-p*PI_LO/d<(J+1)*PI_LO
 rows=residual(d);af=1-Q(d-1,N)
 C=up(sum(v/xi**m for m,v in enumerate(rows))/af)
 C1=up(sum((2+3*m)*v/xi**m for m,v in enumerate(rows))/af)
 Z=up((1+Z0)*exp_upper(C*(1/xi+Q(1,N)))-1)
 assert Q(2,85**2)<Z0**2
 def w(j,r):
  q=sqrt_up(chord2(cl[j],r)/chord2(ch[0],r));return up(q**(d-2))
 small=2*Z
 for j in range(1,d-1):
  g=(d-Q(1,N))*(cl[0]-ch[j])*(1-rs*rs)/(1+rs)**4
  assert g>0
  small+=w(j,rs)*(Z0+(1+Z)*C*(1+rs*rs)/(xi*xi*g))
 assert small<Q(3,2),(d,'small',float(small))
 sep={m:2*(d*N-1)*sin_bounds(d,min(m,d-m))[0] for m in range(1,d)}
 worst=Q(0);cells=768
 for cell in range(cells):
  lo=rs+(1-rs)*cell/cells;hi=rs+(1-rs)*(cell+1)/cells;s=3*lo/4
  x=[sqrt_up(max(chord2(cl[j],s),chord2(cl[j],hi))) for j in range(d)]
  b=up(C*(1+s*s)/(d*N*s*s));bp=up((C1*(1+s*s)+2*C*s*s)/(d*N*s**3))
  T0=up(max(sum(b*x[i]*x[j]/sep[abs(i-j)] for i in range(d) if i!=j) for j in range(d)))
  T1=up(max(sum((bp*x[i]*x[j]+b*(x[i]+x[j]))/sep[abs(i-j)] for i in range(d) if i!=j) for j in range(d)))
  assert T0<1
  Y=up((1+Z)/(1-T0));E=up(Z+T0*Y);R=up(((d+1)*b*T0+T1)/(1-T0));chi=up(p*b*(1+hi*hi)/(d*N-1))
  total=2*E+2*chi*(1+E);tau=lo/4;factor=exp_upper(b*hi/4)
  for j in range(1,d-1):
   gamma=(d*N-1)*(cl[0]-ch[j])*(1+s)/(x[j]**2*x[0]**2)
   assert gamma>0
   decay=exp_neg_upper(gamma*(tau*(1-hi)+tau*tau/2))
   I=min(hi/4,sqrt_up(PI_HI/(2*gamma)))
   if hi<1:I=min(I,1/(gamma*(1-hi)))
   total+=(1+chi)*w(j,hi)*factor*(E*decay+R*Y*I)
  worst=max(worst,total)
  assert total<Q(3,2),(d,cell,float(total))
 print('TRANSPORT PASS',d,'N0',N,'xi',float(xi),'small <=',float(up(small)),'bulk <=',float(up(worst)),flush=True)
 return xi

def powceil(a,p,q):
 # exact upper bound for a^(p/q), a in (0,1], grid 1/10000
 lo,hi=0,10000
 while lo+1<hi:
  m=(lo+hi)//2
  if Q(m,10000)**q>=a**p:hi=m
  else:lo=m
 return Q(hi,10000)

def halfpower_up(x,twop):return up(x**(twop//2)*(sqrt_up(x) if twop%2 else 1))

def lower_powers(d,xi):
 N,J,*_=PARAM[d];cl,ch=cos_bounds(d,0);sn,_=sin_bounds(d,1)
 assert cl-Q(1,8)>Q(78,100) and cl-Q(1,2)>Q(42,100)
 smax={3:Q(1,32),4:Q(34,N),5:Q(44,N),6:Q(60,N),7:Q(75,N)}
 for k in range(8,d):
  assert N>=PARAM[k][0]
  smax[k]=node(k,PARAM[k][1])[0]/N
 # If a lower power is before its established saddle start, use trivial torus bound.
 # G_d >= d(cos(theta)-r/2)*r; k log(1/(1-s)) <= k*s/(1-s).
 lowgap={};highgap={};mult={}
 for k in range(1,d):
  mult[k]=10 if k==3 else 1
  if k<=2:
   lowgap[k]=Q(78,100)*d;highgap[k]=Q(42,100)*d;continue
  sl=smax[k];rmax=powceil(sl,k,d);ratio=powceil(sl,d-k,d)
  g=d*(cl-rmax/2)-k*ratio/(1-sl)
  assert g>0,(d,k,'small-power slope',float(g))
  lowgap[k]=min(Q(78,100)*(d-k),g)
  highgap[k]=Q(42,100)*(d-k)
  if rmax>=Q(1,4):highgap[k]=min(highgap[k],g)
  if k==3:
   assert Q(1,4)**d<Q(1,32)**3
   # r>1/4 beyond the k=3 threshold, so .003N is absorbed in the gap.
   highgap[k]=min(highgap[k],Q(42,100)*(d-k)-Q(12,1000))
 c=signed_coeff(d)
 for start,rad,gaps in [(xi,Q(3,4),lowgap),(Q(N,4),sn,highgap)]:
  # M^-1 * exp(-N G_d) = sqrt(d)*(2pi*Nr)^p / D_d^(d-1).
  pref=sqrt_up(Q(d))*halfpower_up(2*PI_HI*start,d-1)/rad**(d-1)
  total=Q(0)
  for k in range(1,d):
   g=gaps[k];assert g*start>Q(d-1,2)
   total+=abs(c[k])*mult[k]*pref*exp_neg_sharp(g*start)
  assert total<Q(1,10),(d,'lower powers',float(total),{k:float(v) for k,v in gaps.items()})
  print('LOWER POWER PASS',d,'xi>=',float(start),'bound',float(total),flush=True)

if __name__=='__main__':
 for d in map(int,sys.argv[1:] or [8,9,10]):lower_powers(d,transport(d))
