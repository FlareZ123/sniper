#!/usr/bin/env python3
"""Direct upper-lower witness exclusions with asymmetric tangent roofs.
Uses the exact subdivision engines of weighted_shift_cert97 and ordered_triple_cert97.
"""
from fractions import Fraction as F
import argparse
import ordered_triple_cert97 as O
import weighted_shift_cert97 as W

def shape(h,H,m,hbase,N):
 assert 0<h<=hbase<=F(1,2) and h<H<=F(1,2) and h+m>H
 # Upper witnesses are left of 1/2 (for L) and right of 1/2 (for R).
 # 8*h*m>=1 excludes simultaneous opposite-roof upper witnesses of either sign.
 assert h+m/2>=F(1,2) and 8*h*m>=1
 def tangents(k):
  hs=[k+(F(1,2)-k)*i/N for i in range(N+1)]
  return [(x,1/(4*x)-x) for x in hs]
 L=tangents(hbase)+W.reflect(tangents(H)[:-1])+[(h,m)]
 LI=W.active_intervals(L)
 assert min(a for a,s in L)==h and min(a+s for a,s in L)==H
 segs=sorted((lo,hi,a,s) for (a,s),(lo,hi) in zip(L,LI) if lo<hi)
 assert segs[0][0]==0 and segs[-1][1]==1 and all(t[1]==u[0] for t,u in zip(segs,segs[1:]))
 area=sum(a*(hi-lo)+s*(hi*hi-lo*lo)/2 for lo,hi,a,s in segs)
 L=[(a,s) for (a,s),(lo,hi) in zip(L,LI) if lo<hi]
 LI=W.active_intervals(L);R=W.reflect(L);RI=W.active_intervals(R)
 assert LI[-1][0]==0 and RI==[(1-b,1-a) for a,b in LI]
 print('SHAPE',h,H,m,hbase,N,'area',float(area),'rational',str(area),'lines',len(L),flush=True)
 return L,R,LI,RI,area

def run(h,H,m,hbase,N,t,q1,q3,bias,which):
 O.H=H
 L,R,LI,RI,area=shape(h,H,m,hbase,N)
 if (h,H,m,hbase,N)==(F(467,2000),F(159,500),F(277,500),F(6,25),16):
  assert F(399633,1000000)<area<F(399634,1000000)<F(2,5)
 e7,e5=O.DisjunctionEngine(7),O.DisjunctionEngine(5);e6,e4=W.Engine(6),W.Engine(4)
 # Chord of the affine cut equals its value at the apex. Upper witnesses
 # on actual roofs must lie on that cut, hence are encoded as lower witnesses
 # with opposite sign using the affine surrogate.
 A=[(h,m)];AI=[(F(0),F(1))];B=W.reflect(A);BI=AI
 for kind in ['cross','full','rev']:
  cases=[('good',R,RI,L,LI,False,F(0)),('LL',L,LI,L,LI,False,bias),('LR',L,LI,R,RI,False,-bias),('upper-LR',A,AI,R,RI,False,F(0)),('upper-RL',R,RI,A,AI,False,F(0))]
  if kind=='full':cases += [('RRref',R,RI,R,RI,True,bias),('LRref',L,LI,R,RI,True,-bias),('upper-LRref',L,LI,B,BI,False,F(0)),('upper-RLref',B,BI,L,LI,False,F(0))]
  for name,U,UI,V,VI,reflection,offset in cases:
   tag=kind+'-'+name
   if which not in ('all',kind,name,tag) and not (which=='upper' and name.startswith('upper')) and not (which=='lower' and not name.startswith('upper')):continue
   if name=='good' and kind=='rev' and H+h>=F(1,2):print('PASS good reverse analytically',flush=True);continue
   paironly=name=='good' or name.startswith('upper')
   totals=[0]*4;polys=0
   if kind=='cross':I=W.reflect(U);II=[(1-b,1-a) for a,b in UI];J=V;JI=VI;domain=lambda i,j:W.cross_domain(i,j,F(0),h);allowed=lambda i,j:i[0]+j[0]<=1
   elif kind=='full':I=J=V;II=JI=VI;domain=lambda i,j:W.full_domain(i,j,None,F(0),h);allowed=lambda i,j:i[0]<=j[1]
   else:I=U;II=UI;J=V;JI=VI;domain=lambda i,j:O.rev_domain(i,j,h);allowed=lambda i,j:i[0]<=j[1]
   for i,(l1,ai) in enumerate(zip(I,II)):
    if ai[0]>ai[1]:continue
    for j,(l2,bi) in enumerate(zip(J,JI)):
     if bi[0]>bi[1] or not allowed(ai,bi):continue
     bd=domain(ai,bi)
     if paironly:
      P,*_=O.get_polys(kind,U,V,l1,l2);eng=e4 if kind=='full' else e6;cert,skip,dep,weighted=eng.cert(P,bd,(tag,i,j));stats=(cert,0,skip,dep)
     else:
      P=O.half_polys(kind,U,V,l1,l2,reflection,h,t,q1,q3,offset);eng=e5 if kind=='full' else e7;stats=eng.cert4(P,bd,(tag,i,j))
     polys+=1;totals=[a+b if k!=3 else max(a,b) for k,(a,b) in enumerate(zip(totals,stats))]
     if sum(stats[:3])>4000 or stats[3]>45:print(tag,i,j,stats,flush=True)
   print('PASS',tag,polys,totals,flush=True)
 return area

if __name__=='__main__':
 p=argparse.ArgumentParser()
 for name,val in [('h','467/2000'),('H','159/500'),('m','277/500'),('hbase','6/25'),('t','21/20'),('q1','9/20'),('q3','4'),('bias','-3/125')]:p.add_argument('--'+name,type=F,default=F(val))
 p.add_argument('--N',type=int,default=16);p.add_argument('--case',default='all');v=p.parse_args();run(v.h,v.H,v.m,v.hbase,v.N,v.t,v.q1,v.q3,v.bias,v.case)
