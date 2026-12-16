#!/usr/bin/env python3
"""Exact center-bin asymmetric compensation certificate.
All polynomial signs and domain tests use exact rational or integer arithmetic.
"""
from fractions import Fraction as F
import argparse
import weighted_shift_cert97 as W
import ordered_triple_cert97 as O
import multicuts_cert97 as M
add,scale,mul,S=W.add,W.scale,W.mul,W.S
ONE={W.ZERO:1};OriginalEngine=O.DisjunctionEngine
# (t_left,t_right,Young r,central fraction,offset left), closed equal bins.
TABLE=[(F(1),F(1),F(1),F(1,2),F(-4))]*3+[
 (F(164,100),F(73,100),F(248,100),F(1,10),F(-59,1000)),
 (F(99,100),F(62,100),F(18,10),F(72,100),F(63,10000)),
 (F(86,100),F(70,100),F(121,100),F(62,100),F(46,10000)),
 (F(75,100),F(79,100),F(87,100),F(51,100),F(15,10000)),
 (F(8,10),F(112,100),F(61,100),F(76,100),F(287,10000)),
 ]+[(F(1),F(1),F(1),F(1,2),F(4))]*4

def half(kind,U,V,l1,l2,reflection,h,t,q1,q3,bias):
 P,D,A,B,den=O.get_polys(kind,U,V,l1,l2);delta=O.H-h;U0=min(a for a,b in U);U1=min(a+b for a,b in U);a,b=l1;c,d=l2;centre=add(S,scale(A,-1)) if reflection else B
 if kind=='cross':
  assert not reflection;C=W.AB;n=add(scale(mul(C,S),D*U0),mul(W.p,add(scale(S,D*(a-U0)),scale(W.u,D*b)),W.B));extra=W.r;cov=mul(W.A,W.B,W.B,S,W.p,W.p,add(W.r,scale(W.u,-1)))
 elif kind=='rev':
  assert not reflection;C=O.AB;n=mul(O.B,add(mul(add(S,scale(O.x,-1)),add(scale(S,D*a),scale(O.a,D*b))),mul(O.xa,scale(S,D*U1))));extra=ONE;cov=mul(O.A,O.B,O.B,S,O.x,O.xa)
 else:
  assert kind=='full';C=W.E
  if reflection:
   n=add(mul(W.dy,add(scale(S,D*a),scale(W.c,D*b))),mul(add(W.xc,W.yx),add(scale(S,D*c),scale(W.d,D*d))));extra=W.x;cov=mul(W.E,S,add(S,scale(W.y,-1)),W.dy,W.xc)
  else:n=mul(C,add(scale(S,D*U0),scale(W.x,D*(U1-U0))));extra=ONE;cov=mul(C,C,W.x,W.x)
 # K_0=2hA-h^2, D_cov=(1-delta^2)*alpha*x; both cleared.
 den2=scale(mul(den,S,S,extra),D*D)
 K0=add(scale(mul(n,C,S,extra),2*h*D),scale(den2,-h*h));Kp=scale(cov,(1-delta*delta)*D*D)
 PP=tuple(mul(Pi,extra) for Pi in P);outer,central=(PP[1],PP[0]) if reflection else (PP[0],PP[1]);G=[];BINS=len(TABLE)
 assert BINS>0 and bias!=0
 for i,(tl,tr,r,lam,q) in enumerate(TABLE):
  assert tl>0 and tr>0 and r>0 and 0<=lam<=1
  if bias>0:w=tl;v=tr;R=r;l=lam;offset=q;lo,hi=F(i,BINS),F(i+1,BINS)
  else:w=tr;v=tl;R=1/r;l=1-lam;offset=-q;lo,hi=F(BINS-i-1,BINS),F(BINS-i,BINS)
  g=O.integer(add(scale(outer,w*w),scale(central,l),scale(PP[2],w),scale(K0,w*v),scale(Kp,-w*v*R),scale(den2,offset)))
  G.append(((lo,hi),g))
 return PP,tuple(centre.get(next(iter(z)),0) for z in W.z),G

class Dispatch:
 def __init__(self,degree):self.engines={}
 def cert4(self,data,domain,tag):
  PP,centre,G=data;degrees={sum(k) for P in PP for k in P};assert len(degrees)==1;d=degrees.pop()
  if d not in self.engines:self.engines[d]=OriginalEngine(d)
  E=self.engines[d];V=tuple(tuple(int(i==j) for j in range(5)) for i in range(5));P=E.dense(PP+tuple(g for b,g in G));bins=tuple(b for b,g in G)
  stack=[(P,V,0,bins)];nodes=pair=half=skip=maxd=0
  while stack:
   P,V,dep,bins=stack.pop();nodes+=1
   if not domain(V,2**dep):skip+=1;continue
   vals=[sum(a*b for a,b in zip(centre,v)) for v in V];ids=[i for i,b in enumerate(bins) if W.meets(vals,2**dep,b)]
   if not ids:half+=1;maxd=max(maxd,dep);continue
   # Prove pair everywhere or each still-relevant interval separately.
   bad=[i for i in ids if min(P[3+i])<0]
   if not bad:half+=1;maxd=max(maxd,dep);continue
   if E.prove(P[:3]) is not None:pair+=1;maxd=max(maxd,dep);continue
   assert nodes<3000000 and dep<80,(tag,nodes,dep,V,[bins[i] for i in bad])
   P=P[:3]+tuple(P[3+i] for i in bad);bins=tuple(bins[i] for i in bad)
   i,j=max(W.EDGES,key=lambda ij:sum((a-b)**2 for a,b in zip(V[ij[0]],V[ij[1]])));V2=tuple(tuple(2*a for a in v) for v in V);mid=tuple(a+b for a,b in zip(V[i],V[j]));A,B=list(V2),list(V2);A[j]=B[i]=mid
   for ii,jj,Vn in ((j,i,tuple(B)),(i,j,tuple(A))):
    if not domain(Vn,2**(dep+1)):nodes+=1;skip+=1
    else:stack.append((E.split4(P,ii,jj),Vn,dep+1,bins))
  assert nodes==2*(pair+half+skip)-1
  return pair,half,skip,maxd

def run(h,H,m,k,n,hbase,N,which):
 O.half_polys=half;O.DisjunctionEngine=Dispatch;assert 0<H-h<1
 return M.run(h,H,m,k,n,hbase,N,F(1),F(0),F(0),F(1),which)
if __name__=='__main__':
 p=argparse.ArgumentParser()
 for name,val in [('h','203/1000'),('H','3151/10000'),('m','974/1250'),('k','159/625'),('n','4917/10000'),('hbase','1/4')]:p.add_argument('--'+name,type=F,default=F(val))
 p.add_argument('--N',type=int,default=12);p.add_argument('--case',default='all');v=p.parse_args();area=run(v.h,v.H,v.m,v.k,v.n,v.hbase,v.N,v.case)
 if (v.h,v.H,v.m,v.k,v.n,v.hbase,v.N)==(F(203,1000),F(3151,10000),F(974,1250),F(159,625),F(4917,10000),F(1,4),12):
  assert area<F(1987,5000)
 print('AREA',area,float(area),flush=True)
