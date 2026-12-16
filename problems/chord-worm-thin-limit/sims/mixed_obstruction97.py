#!/usr/bin/env python3
"""Exact counterexample to a smaller one-cut roof; no certificate failure is used."""
from fractions import Fraction as F

def lines(h,H,m,k,N=16):
 def tangents(a):
  hs=[a+(F(1,2)-a)*i/N for i in range(N+1)]
  return [(b,1/(4*b)-b) for b in hs]
 return tangents(k)+[(a+b,-b) for a,b in tangents(H)[:-1]]+[(h,m)]

def check():
 h,H,m,k=F(1,5),F(13,40),F(63,100),F(1,4)
 ls=lines(h,H,m,k);L=lambda z:min(a+b*z for a,b in ls);R=lambda z:L(1-z)
 x,y=F(17,80),F(3,4)
 assert L(0)==h and L(1)==H
 NT=x*(y-x)/y;NS=(y-x)*(1-y)/(1-x);rho=x*(y-x)*(1-y)/(y*(1-x));det=NT*NS-rho*rho
 BT=(1-x/y)*H+(x/y)*L(1-y)
 BS=((1-y)*L(1-x)+(y-x)*h)/(1-x)
 A=max(L(x),BT);B=BS
 a=F(67,200);b=F(271,1000)
 assert a>A and b>B and det>0
 w=(NS*a-rho*b)/det;t=(NT*b-rho*a)/det
 assert w>0 and t>0
 slopes=[w*(y-x)/y,-w*x/y-t*(1-y)/(1-x),t*(y-x)/(1-x)]
 lengths=[x,y-x,1-y];f=[F(0)]
 for l,s in zip(lengths,slopes):f.append(f[-1]+l*s)
 E=sum(l*s*s for l,s in zip(lengths,slopes));assert f[-1]==0 and E<1
 assert f[1]-x/y*f[2]==a
 assert (1-y)/(1-x)*f[1]-f[2]==b
 assert a>L(x) and a>(1-x/y)*L(0)+x/y*L(y) and a>BT and b>BS
 print('thresholds',L(x),BT,BS)
 print('weights',w,t,'deviations',a,b)
 print('vertices',[(str(u),str(v)) for u,v in zip([0,x,y,1],f)])
 print('energy',E,float(E))
 xs={F(0),F(1)}
 for c,d in ls:
  for a,b in ls:
   if d!=b:
    z=(a-c)/(d-b)
    if 0<z<1:xs.add(z)
 xs=sorted(xs);area=sum((r-l)*(L(l)+L(r))/2 for l,r in zip(xs,xs[1:]))
 print('nonuniversal candidate area',float(area));assert area<F(2,5)
if __name__=='__main__':check()
