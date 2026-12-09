#!/usr/bin/env python3
"""Exact Bernstein certificates for the column-normalized prefix B*.
Agent 44's chain/capacity scalar proof, with A0*=(n-1)m(m+1)/2;
new tangent at the complementary density breakpoint, including plateau.
"""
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
 def eval(self,z,y):return sum(v*z**i*y**j for (i,j),v in self.items())
def bernstein(p,z0,z1,y0,y1):
 X=P({(0,0):z0,(1,0):z1-z0});Y=P({(0,0):y0,(0,1):y1-y0})
 t=sum((v*X**i*Y**j for (i,j),v in p.items()),P());m=max(i for i,j in p);n=max(j for i,j in p)
 return [sum(v*F(comb(a,i),comb(m,i))*F(comb(b,j),comb(n,j)) for (i,j),v in t.items() if i<=a and j<=b) for a in range(m+1) for b in range(n+1)]
z=P({(1,0):F(1)});y=P({(0,1):F(1)});rho=1-z

def checks_for(l,theta=F(0),mode='linear',f=F(9,20),g=F(3,10),ell=F(13,100)):
 # All quantities normalized by appropriate powers of n; z=k/n,y=1/n.
 b=(l*l*(1+l*l)/(1-l*l)**2-l*l)/2
 c=l**3/8*(16*l**4*(1+l**4)/(1-l**4)**3+12*l**4/(1-l**4)**2+2/(1-l**4))
 C=y+F(8,25)*(1+y)/l
 A=25*l/32+625*b/256*y+15625*c/2048*y*y
 ap=[(25*l/8)**5/F(480)*l**(4*j)/(1-l**4 if j==2 else 1) for j in range(3)]
 Q=z*(2-z+y)/2;T0=(Q+z*y)/2;D0=T0/2
 N2=1+3*y/2;Np=1+5*y/2
 def Wlinear(p,N,x):return (N**(p+2)-(N-x)**(p+2))/((p+1)*(p+2))-x*(N-x)**(p+1)/(p+1)
 if mode=='plateau':
  # At T*=D0, p*=D0/k+k/2 in the plateau part of capacity.
  f=(2+3*z+3*y)/8
  assert theta==0
  def Wbar(p,N):return Wlinear(p,N,z)+z*((N-z)**(p+1)-(N-f)**(p+1))/(p+1)
 elif mode=='boundary':
  f=z
  def Wbar(p,N):return Wlinear(p,N,f)+(N-f)**p*(D0-f*f/2)
 else:
  def Wbar(p,N):return Wlinear(p,N,f)+(N-f)**p*(D0-f*f/2)
 if theta:
  # Integrated joint chain envelope of Agent 44 (k/n>=1/2).
  x=z;t=(x-g)/2;H=x*x*t-F(3,2)*x*t*t+F(7,12)*t**3;Hp=x*x-3*x*t+F(7,4)*t*t
  env=H-ell*t+F(3,2)*(Hp-ell)**2;assert all(j==0 for i,j in env)
  J=sum(v*((1+3*y)**(i+1)-(z+3*y)**(i+1))/(i+1) for (i,j),v in env.items())
 else:J=P(0)
 M0=A*(theta*(J+ell*D0)+(1-theta)*Wbar(2,N2))+sum(a*Wbar(p,Np) for a,p in zip(ap,[6,10,14]))
 Md=A*(theta*ell+(1-theta)*(N2-f)**2)+sum(a*(Np-f)**p for a,p in zip(ap,[6,10,14]))
 Mu=A*(theta*(1+2*y)**2+(1-theta)*(N2-f)**2)+sum(a*(Np-f)**p for a,p in zip(ap,[6,10,14]))
 A0=(1-y)*rho*(rho+y)/2
 # Use actual triangular domain instead of global slope signs.
 T=3*C-F(1,2)+3*y/4+Md
 U=-C-F(1,2)-3*y/4+Mu
 L=rho*T-3*D0/4
 R=L-2*rho*C
 V=rho*U+3*D0/4
 M=rho*(A0-(3*C-F(1,2)+3*y/4)*D0-M0)+3*D0**2/8
 end=z*rho
 return {'break in domain':end-D0,
         'zero':M+L*D0,
         'break':M,
         'break u':M-V*D0,
         'end':M-R*(end-D0),
         'end u':M-R*(end-D0)-V*end}

# (n_min, z_min, z_max, lambda, theta, mode, f, g, ell).
CASES=[
 (200,'.25','.4','.7','0','plateau','.45','.3','.13'),
 (200,'.4','.45','.7','0','boundary','.45','.3','.13'),
 (200,'.45','.5','.7','0','linear','.45','.3','.13'),
 (200,'.5','.55','.825','1','linear','.4693','.3312','.1734'),
 (500,'.55','.565','.848','.99','linear','.48','.31','.157'),
 (1000,'.565','.57','.862','.98','linear','.4812','.3042','.152'),
 (2000,'.57','.575','.8712','.9716','linear','.4828','.2981','.1474'),
 (5000,'.575','.579','.8784','.964','linear','.484','.293','.144'),
 (50000,'.579','.58','.8835','.9622','linear','.4843','.2919','.1428'),
]
if __name__=='__main__':
 total=0;last=F(1,4);lastn=20
 for n,lo,hi,l,t,mode,f,g,ell in CASES:
  lo,hi,l,t,f,g,ell=map(F,(lo,hi,l,t,f,g,ell));Y=F(1,n)
  assert lo==last and n>=lastn and 0<lo<hi<1 and 0<l<1 and 0<=t<=1
  if t:assert lo>=F(1,2) and 0<=g<=lo and ell>=0
  if mode=='linear':assert 0<=f<=lo
  if mode=='plateau':assert hi<=F(2,5) and (2+3*hi+3*Y)/8<=1
  count=0;worst=None
  for name,p in checks_for(l,t,mode,f,g,ell).items():
   coeffs=bernstein(p,lo,hi,F(0),Y);mn=min(coeffs)
   assert mn>0,(n,lo,hi,name,mn)
   count+=len(coeffs);worst=mn if worst is None else min(worst,mn)
  total+=count;last=hi;lastn=n
  print('PASS',n,lo,hi,l,t,mode,f,g,ell,count,float(worst))
 assert total==6434 and last==F(29,50)
 print('PASS all nine rectangles:',total,'exact positive Bernstein coefficients')
