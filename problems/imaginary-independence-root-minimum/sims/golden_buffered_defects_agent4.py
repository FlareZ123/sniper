#!/usr/bin/env python3
"""Exact certificate for arbitrary-degree buffered defects and clique-load extensions."""
from fractions import Fraction as F
from pathlib import Path
import json
import golden_two_defect_agent4 as D
import golden_separated_defect_agent4 as S
P=json.loads(Path(__file__).with_name('golden_separated_defect_cert_agent4.json').read_text())['tight']
assert P['scale']==10000
N=tuple(map(tuple,P['normals']));C=tuple(P['constants']);S.NORMALS=N
axis=dict(zip(N,C));U=D.SCALE
assert len(N)==len(C)==40
# Outer polygon containing log D(1+i,beta) and zero; all constants / 10000.
Q=tuple(x+500 for x in [37565,2,2,2,2,2,2,2,2,2,2,2,2,2,1068,224022,7367,193496,273359,7094,430439,491947,23074,1103668,16776,1244671,28304,633310,635428,12379,587307,541879,23492,975192,11963,704262,13450,270589,194645,2282])

def check_disk():
 rho=F(618034,10**6)
 assert D.BETA[1]<rho*U and rho<1
 # |w|>=sqrt(2)-rho>2/3, and |dw/dt|<=2*rho<4/3.
 assert (rho+F(2,3))**2<2 and 2*rho<F(4,3)
 count=0
 def rec(a,b,sgn,depth):
  nonlocal count
  t=(a+b)/2
  x=1+sgn*rho*(1-t*t)/(1+t*t); y=1+sgn*rho*2*t/(1+t*t)
  assert x>0 and y>0
  L=D.div(S.log_point(x*x+y*y),2);A=S.atan_point(y/x)
  # The analytic log on this circle has derivative modulus < 2.
  err=b-a
  if all(F(D.add(D.scale(L,i),D.scale(A,j))[1],U)+(abs(i)+abs(j))*err<F(q,10000) for (i,j),q in zip(N,Q)):
   count+=1;return
  assert depth<25
  rec(a,t,sgn,depth+1);rec(t,b,sgn,depth+1)
 for sgn in [-1,1]:rec(F(-1),F(1),sgn,0)
 print('DISK LOG EXACT PASS',count,flush=True)
 print('BUFFER IMAGE EXACT PASS',S.image_check([p+q for p,q in zip(C,Q)],C),flush=True)
 # If z in P then |1+i beta exp(-z)|^2>1:
 # 2 sin(y)+beta exp(-x) >= -2*0.156+beta exp(-0.6585)>0.
 assert axis[0,-1]==1560 and axis[1,0]==6585 and axis[0,1]<15700
 assert D.mul(D.BETA,D.exp_point(F(-axis[1,0],10000)))[0]>2*axis[0,-1]*U//10000
 print('PORT MODULUS EXACT PASS',flush=True)

# Bound a real functional of lambda exp(-z) on kP by interval subdivision in y.
def support(k,a,b,threshold):
 rows=[(i,j,F(k*c,10000)) for (i,j),c in zip(N,C)]
 lo=max(c/j for i,j,c in rows if i==0 and j<0); hi=min(c/j for i,j,c in rows if i==0 and j>0)
 lower=[(c/i,-F(j,i)) for i,j,c in rows if i<0];upper=[(c/i,-F(j,i)) for i,j,c in rows if i>0]
 def rec(l,h,depth):
  xl=max(c+s*(l if s>=0 else h) for c,s in lower);xh=min(c+s*(h if s>=0 else l) for c,s in upper)
  if xl>xh:return 1
  g=D.mul(D.mul(D.BETA,D.exp_range(-xh,-xl)),D.trig(a,b,l,h))[0]
  if F(g,U)>threshold:return 1
  assert depth<25 and l<h,(k,a,b,l,h,F(g,U),threshold)
  m=(l+h)/2;return rec(l,m,depth+1)+rec(m,h,depth+1)
 return rec(lo,hi,0)

def phase_lower(k,t):
 # Re W > 0 on kP from the previous invariant.  Arg W > t iff
 # beta exp(-x) cos(y+t) > sin(t), for W=1+i beta exp(-z).
 rows=[(i,j,F(k*c,10000)) for (i,j),c in zip(N,C)]
 lo=max(c/j for i,j,c in rows if i==0 and j<0); hi=min(c/j for i,j,c in rows if i==0 and j>0)
 lower=[(c/i,-F(j,i)) for i,j,c in rows if i<0];upper=[(c/i,-F(j,i)) for i,j,c in rows if i>0]
 st=D.sincos_point(t)[0]
 def rec(l,h,depth):
  xl=max(c+s*(l if s>=0 else h) for c,s in lower);xh=min(c+s*(h if s>=0 else l) for c,s in upper)
  if xl>xh:return 1
  cos=D.trig(0,1,l+t,h+t)
  g=D.add(D.mul(D.mul(D.BETA,D.exp_range(-xh,-xl)),cos),D.neg(st))[0]
  if g>0:return 1
  assert depth<25 and l<h,(k,t,l,h,F(g,U))
  m=(l+h)/2;return rec(l,m,depth+1)+rec(m,h,depth+1)
 return rec(lo,hi,0)

if __name__=='__main__':
 check_disk()
 for k,a,b,n in [(5,1000,585,19),(6,1000,253,9),(7,1000,-24,6),(8,1000,-262,4),(9,1000,-526,2)]:
  print('CLIQUE CAP EXACT PASS',k,n,support(k,a,b,-F(a,n)),flush=True)
 for k,t in [(3,F(-27,1000)),(2,F(111,1000)),(1,F(268,1000)),(0,F(553,1000))]:
  print('INCIDENCE PHASE EXACT PASS',k,str(t),phase_lower(k,t),flush=True)
 assert F(S.PI[0],U)>F(314159,100000)
 print('ALL EXACT PASS',flush=True)
