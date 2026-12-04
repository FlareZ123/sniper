#!/usr/bin/env python3
"""Exact direct-path pole-moment and rank certificate; only stdlib."""
from fractions import Fraction as F
from math import comb
from collections import defaultdict
class P(dict):
 def __init__(self,a=0):super().__init__(a if isinstance(a,dict) else ({(0,0):F(a)} if a else {}))
 def __add__(self,b):
  c=defaultdict(F,self)
  for ij,v in P(b).items():c[ij]+=v
  return P({ij:v for ij,v in c.items() if v})
 __radd__=__add__
 def __neg__(self):return P({ij:-v for ij,v in self.items()})
 def __sub__(self,b):return self+-P(b)
 def __rsub__(self,b):return P(b)+-self
 def __mul__(self,b):
  c=defaultdict(F)
  for (i,j),v in self.items():
   for (k,l),w in P(b).items():c[i+k,j+l]+=v*w
  return P({ij:v for ij,v in c.items() if v})
 __rmul__=__mul__
 def __truediv__(self,b):return self*F(1,b)
 def __pow__(self,n):
  assert n>=0
  r=P(1);a=self
  while n:
   if n&1:r=r*a
   a=a*a;n//=2
  return r

def bernstein(p,x0=F(0),x1=F(1),y0=F(0),y1=F(1)):
 X=P({(0,0):x0,(1,0):x1-x0});Y=P({(0,0):y0,(0,1):y1-y0})
 t=sum((v*X**i*Y**j for (i,j),v in p.items()),P())
 m=max(i for i,j in p);n=max(j for i,j in p)
 return [sum(v*F(comb(a,i),comb(m,i))*F(comb(b,j),comb(n,j))
             for (i,j),v in t.items() if i<=a and j<=b)
         for a in range(m+1) for b in range(n+1)]

A=[F(11,200),F(3,2000),F(3,50000),F(3,1000000)]
B=[F(59,100),F(201,1000),F(3,25),F(43,500)]
X=P({(1,0):F(1)});Y=P({(0,1):F(1)})

def verify_rect(p,depth=0,x0=F(0),x1=F(1),y0=F(0),y1=F(1)):
 c=bernstein(p,x0,x1,y0,y1)
 if min(c)>0:return 1,len(c),min(c)
 if depth>=10:raise Exception('unable to certify',depth,x0,x1,y0,y1,min(c))
 if depth%2==0:
  mid=(x0+x1)/2;left=verify_rect(p,depth+1,x0,mid,y0,y1);right=verify_rect(p,depth+1,mid,x1,y0,y1)
 else:
  mid=(y0+y1)/2;left=verify_rect(p,depth+1,x0,x1,y0,mid);right=verify_rect(p,depth+1,x0,x1,mid,y1)
 return left[0]+right[0],left[1]+right[1],min(left[2],right[2])

def verify_moments():
 total=0
 for p,a,b in zip([2,6,10,14],A,B):
  nr=nc=0;worst=None
  for z0,z1,order in [(F(0),F(1,3),[0,1,3]),(F(1,3),F(1,2),[0,1,2,3]),(F(1,2),F(1),[0,2,1,3])]:
   z=z0+(z1-z0)*X;cuts=[P(0),z,1-z,(1+z)/2]
   for idx,(left,right) in enumerate(zip(order,order[1:])):
    r=cuts[left]+(cuts[right]-cuts[left])*Y
    I=lambda a:F(p,p+1)*r**(p+1)-a*r**p+a**(p+1)/(p+1)
    f=r**p*(1-r+z)
    if 1 in order[:idx+1]:f-=I(z)
    if 2 in order[:idx+1]:f-=I(1-z)
    v=verify_rect(a+b*z-f)
    nr+=v[0];nc+=v[1];worst=v[2] if worst is None else min(worst,v[2])
  print('moment',p,'rectangles',nr,'coefficients',nc,'min',float(worst),flush=True);total+=nc
 print('moment total',total,flush=True)

def bound(H,z,l):
 H=F(H);z=F(z);l=F(l)
 C=1+F(8,25)*(H+1)/l
 b=(l*l*(1+l*l)/(1-l*l)**2-l*l)/2
 c=l**3/8*(16*l**4*(1+l**4)/(1-l**4)**3+12*l**4/(1-l**4)**2+2/(1-l**4))
 A0=25*l/(32*H)+625*b/(256*H**2)+15625*c/(2048*H**3)
 a=(25*l/8)**5/480
 ap=[A0,a/H**5,a*l**4/H**9,a*l**8/((1-l**4)*H**13)]
 val=(3-z)*C+sum(coef*(H+4)**p*(al+be*z+(4*al+3*be)/H) for coef,p,al,be in zip(ap,[2,6,10,14],A,B))
 return 2*val/(H*(1+z))

CASES=[(100,F(243,100),F(451,500)),(200,F(229,100),F(463,500)),
       (500,F(219,100),F(947,1000)),(1000,F(107,50),F(959,1000)),
       (2000,F(211,100),F(967,1000)),(5000,F(52,25),F(122,125)),
       (10000,F(258,125),F(981,1000)),(20000,F(513,250),F(983,1000)),
       (100000,F(2041,1000),F(123,125))]
def verify_rank():
 for H,N,l in CASES:
  margin=min(N-bound(H,z,l) for z in [0,1]);assert margin>0,(H,N,l,margin)
  print('rank',H,'n/H >=',str(N),'lambda',str(l),'margin',float(margin))
 print('rank total',2*len(CASES),'exact endpoint comparisons')

if __name__=='__main__':
 verify_moments();verify_rank()
