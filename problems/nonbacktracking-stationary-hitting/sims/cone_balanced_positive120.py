#!/usr/bin/env python3
from sympy.polys.fields import field
from sympy import QQ
from math import comb
from collections import defaultdict
from fractions import Fraction as F
K,b,n=field('b,n',QQ);R=K.ring
k=K(1);alpha=b; h=1/(1+k); p=1+alpha; t=n*h; w=n/(p-3*n); u=1-4*n
v=n*u/((b+n)*(p-3*n)); eta=w*u/(h*u+(1-h)*(b+n))
Gi=1/(1-t-w); Go=1/(1-t-v); ci=1/(1-2*w); co=1/(1-2*v); c=1/(1-w-v)
L=n*Gi+ci+alpha*c; v0=(alpha+n)*(b+n)/u; Om=n*Go+b*c+2*v0*co
A=w-n/(p-3*n)**2-(1-h)*w*w/(1-t)+h*(1-2*t)*eta/(1+eta)
D=(1-t-w)*(w+t-2*t*eta/(1+eta)); U=(1-2*t)*t/(1+eta)+(w-t)**2
Dstar=n/L-A; s0=D-U-A-3*ci*n*n/L**2
K_H1=n*n*c*c*b*(1-2*b)/(Om*L*L)
K_H2=n*n*c*c*(1-b)*(2*b-1)/(Om*L*L)
Bc1=s0-(1-2*n)*Dstar-K_H1;Bc2=s0-(1-2*n)*Dstar-K_H2
q=K(1)/15
vals=[('gap1',(Dstar-q*s0)/n**2,F(1,21),F(3,4)),('gap2lo',(Dstar-2*q*Bc1)/n**2,F(1,21),F(1,2)),('gap2hi',(Dstar-2*q*Bc2)/n**2,F(1,2),F(3,4))]
def transform(P, axis, lo, hi):
    lo,hi=F(lo),F(hi); D0=lo.denominator*hi.denominator
    l=lo.numerator*(D0//lo.denominator); h=hi.numerator*(D0//hi.denominator)
    d=int(P.degrees()[axis]); pol=[]
    for i in range(d+1):
        a=[0]*(d+1)
        for j in range(i+1):
            v=comb(i,j)*l**(i-j)*h**j*D0**(d-i)
            if v:
                for z in range(d-i+1): a[j+z]+=v*comb(d-i,z)
        pol.append(a)
    out=defaultdict(int)
    for ex,c in P.items():
        for j,v in enumerate(pol[ex[axis]]):
            if v:
                e=list(ex);e[axis]=j;out[tuple(e)]+=c*v
    return R.from_dict({e:v for e,v in out.items() if v})
for name,v,lo,hi in vals:
 signs=[]
 for P in [v.numer,v.denom]:
  P=transform(P,0,lo,hi);P=transform(P,1,F(1,1000),0)
  sign=1 if P.get((0,0),0)>0 else -1
  assert P.get((0,0),0)!=0 and all(sign*c>0 for c in P.values())
  signs.append(sign)
  print(name,P.degrees(),len(P),sign,flush=True)
 assert signs[0]==signs[1]
