#!/usr/bin/env python3
"""Independent exact full-metric checks of gap enclosures and phase-free bounds."""
from fractions import Fraction as F
from math import gcd, ceil, floor
from random import Random
import argparse
from zhai_feedback142_v2 import geom
from zhai_phasefree142 import forms,joint_segments,seg_int,val

def distances(p,N,m):
 A={i*p%m for i in range(N+1)}
 return [min((ell-x)%m for x in A) for ell in range(m)]

def metric(q,m,p,z,h,phi):
 ds=[distances(p,n,m) for n in range(2*q)];t=h-phi; a=h/q
 pts=sorted({F(0),F(1),phi,(2*phi)%1});mu=D=F(0)
 for l,r in zip(pts,pts[1:]):
  s=(l+r)/2;c1=ceil(phi-s);c2=ceil(2*phi-s);I1=t+c1;I2=2*t+c2
  for n in range(q):
   for ell in range(m):
    W=min(ds[n][ell],I1+ds[n+q][(ell-z-c1)%m],I2)
    mu+=(r-l)*(n*a+s+W);D=max(D,n*a+r+W)
 return mu/(q*m),D

def coeff(q,m,p,K):
 v=pow(p,-1,m);pts={0};H=[F(0)];B=[F(0)];T=[F(0)];S=[F(0)]
 for j in range(1,K+1):
  pts.add((j-1)*v%m);x=sorted(pts);g=[b-a for a,b in zip(x,x[1:]+[m])]
  H.append(F(max(g),q))
  B.append(F(sum(sum(max(0,L-1-n) for n in range(q)) for L in g),q*m))
  T.append(F(sum(sum(max(0,L-1-n) for n in range(q,2*q)) for L in g),q*m))
  S.append(F(sum(max(0,L-q-1) for L in g),m))
 return H,B,T,S

def test(cases):
 rng=Random(142);checks=0
 for _ in range(cases):
  q=rng.randrange(2,31);m=rng.randrange(q+2,2*q+2);p=rng.choice([x for x in range(1,m) if gcd(x,m)==1]);z=rng.randrange(m)
  h=F(rng.randrange(8,min(32,m)*8+1),8);phi=F(rng.randrange(8),8);K=ceil(h)+1
  u=F(min(pow(p,-1,m),m-pow(p,-1,m)),m);rho=F(m,q);e=F(1,q)
  H,B,T,S=coeff(q,m,p,K)
  exact=geom(((rho,rho),(u,u),(e,e)),K)
  assert exact is not None
  assert exact[6:]==(H,B,T,S),(q,m,p,h,exact[6:],(H,B,T,S))
  # Verify conservative gap moment/largest gap bounds in nontrivial boxes.
  w=F(rng.randrange(1,17),128)
  box=((max(F(1),rho-w),rho+w),(max(F(0),u-w),min(F(1,2),u+w)),(max(F(0),e-w),e+w))
  G=geom(box,K);assert G is not None
  assert all(x<=y for x,y in zip(G[6],H))
  for x,y in zip(G[7:],(B,T,S)):assert all(a>=b for a,b in zip(x,y))
  mu,D=metric(q,m,p,z,h,phi)
  f=(D,F(0));fe=(D,2*e)
  # Phase-free upper, with exact coefficients and exact integration.
  M=F(1,2)+(1-e)*h/2
  for j in range(1,ceil(h)+1):
   M+=min(F(1),h-j+1)*B[j]
   M+=sum(seg_int(a,b,x,min(y,h)) for x,y,a,b in joint_segments(T[j],S[j],fe,h,h,j) if x<h)
  assert mu<=M,(q,m,p,z,h,phi,mu,M,D)
  for form in forms(exact,h,h,K):assert val(form,h)<=D,(q,m,p,z,h,phi,form,D)
  checks+=1
 print('PASS exact phase-free and Farey gap enclosures',checks)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--cases',type=int,default=1000);a=p.parse_args();test(a.cases)
