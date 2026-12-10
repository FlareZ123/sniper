#!/usr/bin/env python3
"""Primitive-aware ordered triple certificate. Exact integer/Fraction arithmetic.
Reuse the full opposite-pair and two-cut domains; improve only the outer
covariance compensation in the half polynomials. No floating-point tests.
"""
from fractions import Fraction as F
import argparse
import weighted_shift_cert97 as W
import ordered_triple_cert97 as O
import multicuts_cert97 as M
add,scale,mul,S=W.add,W.scale,W.mul,W.S
ONE={W.ZERO:1}
OriginalEngine=O.DisjunctionEngine
class Dispatch:
 def __init__(self,degree):self.engines={}
 def cert4(self,polys,domain,tag):
  degrees={sum(k) for P in polys for k in P}
  assert len(degrees)==1
  d=degrees.pop()
  if d not in self.engines:self.engines[d]=OriginalEngine(d)
  return self.engines[d].cert4(polys,domain,tag)

def half(kind,U,V,l1,l2,reflection,h,t,q1,q3,bias):
 P,D,A,B,den=O.get_polys(kind,U,V,l1,l2);delta=O.H-h
 U0=min(a for a,b in U);U1=min(a+b for a,b in U)
 a,b=l1;c,d=l2
 centre=add(S,scale(A,-1)) if reflection else B
 if kind=='cross':
  assert not reflection
  C=W.AB
  n=add(scale(mul(C,S),D*U0),mul(W.p,add(scale(S,D*(a-U0)),scale(W.u,D*b)),W.B))
  extra=W.r
  # alpha*x = p^2 (r-u)/(A r S)
  cov=mul(W.A,W.B,W.B,S,W.p,W.p,add(W.r,scale(W.u,-1)))
 elif kind=='rev':
  assert not reflection
  C=O.AB
  n=mul(O.B,add(mul(add(S,scale(O.x,-1)),add(scale(S,D*a),scale(O.a,D*b))),mul(O.xa,scale(S,D*U1))))
  extra=ONE
  # alpha*x = x (x-a)/(S (1-a))
  cov=mul(O.A,O.B,O.B,S,O.x,O.xa)
 else:
  assert kind=='full'
  C=W.E
  if reflection:
   n=add(mul(W.dy,add(scale(S,D*a),scale(W.c,D*b))),mul(add(W.xc,W.yx),add(scale(S,D*c),scale(W.d,D*d))))
   extra=W.x
   # reflected alpha*x = (S-y) (d-y) (x-c)/(S E x)
   cov=mul(W.E,S,add(S,scale(W.y,-1)),W.dy,W.xc)
  else:
   n=mul(C,add(scale(S,D*U0),scale(W.x,D*(U1-U0))))
   extra=ONE
   cov=mul(C,C,W.x,W.x)
 # K=2h*outer_threshold-h^2-(1-delta^2)*alpha*outer_apex.
 # Common homogeneous clearing factor D^2 C^2 S^2 extra.
 K=add(scale(mul(n,C,S,extra),2*h*D),scale(mul(den,S,S,extra),-h*h*D*D),scale(cov,(delta*delta-1)*D*D))
 Q=add(centre,scale(S,-F(1,2)))
 qpoly=add(scale(mul(Q,S,S),q1),scale(mul(Q,Q,Q),q3),scale(mul(S,S,S),-bias))
 G=add(scale(mul(P[0],extra),F(1,2) if reflection else t*t),scale(mul(P[1],extra),t*t if reflection else F(1,2)),scale(mul(P[2],extra),t),scale(K,t*t))
 # Scale the fourth polynomial independently; pair weights retain common scale.
 G=O.integer(add(mul(G,S),scale(mul(qpoly,den,extra),D*D)))
 return tuple(O.integer(mul(Pi,extra,S)) for Pi in P)+(G,)

def run(h,H,m,k,n,hbase,N,t,q1,q3,bias,which):
 O.half_polys=half
 O.DisjunctionEngine=Dispatch
 assert 0<H-h<1
 return M.run(h,H,m,k,n,hbase,N,t,q1,q3,bias,which)

if __name__=='__main__':
 p=argparse.ArgumentParser()
 for name,val in [('h','203/1000'),('H','3151/10000'),('m','974/1250'),('k','159/625'),('n','4917/10000'),('hbase','1/4'),('t','2189/2500'),('q1','3481/10000'),('q3','4531/2000'),('bias','-597/50000')]:p.add_argument('--'+name,type=F,default=F(val))
 p.add_argument('--N',type=int,default=12);p.add_argument('--case',default='all');v=p.parse_args()
 area=run(v.h,v.H,v.m,v.k,v.n,v.hbase,v.N,v.t,v.q1,v.q3,v.bias,v.case)
 print('AREA',area,float(area),flush=True)
