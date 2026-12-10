#!/usr/bin/env python3
"""Multiple affine cuts: exact upper/upper convex quadratics, upper/lower
surrogate pairs, and lower-only ordered triples. All arithmetic exact.
"""
from fractions import Fraction as F
import argparse
import ordered_triple_cert97 as O
import weighted_shift_cert97 as W

def upper_upper(A,B):
 h,m=A;k,n=B;H=h+k
 # q(x,v)=(H+mx+nv)^2-x-v+(x-v)^2 on [0,1/2]^2.
 # Positive definite Hessian since m,n>0: solve all edge stationary
 # points and the interior 2x2 system, evaluate them and corners.
 aa=m*m+1;bb=m*n-1;cc=n*n+1;dx=2*H*m-1;dy=2*H*n-1
 det=aa*cc-bb*bb;assert aa>0 and det>0
 half=F(1,2)
 def in_box(x,y):return 0<=x<=half and 0<=y<=half
 pts=[(x,y) for x in (F(0),half) for y in (F(0),half)]
 for x in (F(0),half):
  y=-(2*bb*x+dy)/(2*cc)
  if in_box(x,y):pts.append((x,y))
 for y in (F(0),half):
  x=-(2*bb*y+dx)/(2*aa)
  if in_box(x,y):pts.append((x,y))
 x=(bb*dy-cc*dx)/(2*det);y=(bb*dx-aa*dy)/(2*det)
 if in_box(x,y):pts.append((x,y))
 val=min((H+m*x+n*y)**2-x-y+(x-y)**2 for x,y in pts)
 assert val>=0,(A,B,val,pts)
 return val

def shape(h,H,m,k,n,hbase,N):
 assert 0<h<=min(hbase,k)<=F(1,2) and h<H<=F(1,2) and h+m>H and k+n>H
 cuts=[(h,m),(k,n)];assert all(a>0 and b>0 and a+b/2>=F(1,2) for a,b in cuts)
 print('upper-upper minimum',min(upper_upper(A,B) for A in cuts for B in cuts),flush=True)
 def tangents(k):
  hs=[k+(F(1,2)-k)*i/N for i in range(N+1)]
  return [(x,1/(4*x)-x) for x in hs]
 L=tangents(hbase)+W.reflect(tangents(H)[:-1])+cuts
 LI=W.active_intervals(L)
 assert min(a for a,s in L)==h and min(a+s for a,s in L)==H
 segs=sorted((lo,hi,a,s) for (a,s),(lo,hi) in zip(L,LI) if lo<hi)
 assert segs[0][0]==0 and segs[-1][1]==1 and all(t[1]==u[0] for t,u in zip(segs,segs[1:]))
 area=sum(a*(hi-lo)+s*(hi*hi-lo*lo)/2 for lo,hi,a,s in segs)
 L=[(a,s) for (a,s),(lo,hi) in zip(L,LI) if lo<hi]
 LI=W.active_intervals(L);R=W.reflect(L);RI=W.active_intervals(R)
 assert RI==[(1-b,1-a) for a,b in LI]
 print('SHAPE',h,H,m,k,n,hbase,N,'area',float(area),'rational',str(area),'lines',len(L),flush=True)
 return L,R,LI,RI,area,cuts

def run(h,H,m,k,n,hbase,N,t,q1,q3,bias,which):
 O.H=H
 L,R,LI,RI,area,cuts=shape(h,H,m,k,n,hbase,N)
 if (h,H,m,k,n,hbase,N)==(F(209,1000),F(127,400),F(183,250),F(627,2500),F(1,2),F(1,4),16):
  assert F(397797,1000000)<area<F(397798,1000000)<F(199,500)
 e7,e5=O.DisjunctionEngine(7),O.DisjunctionEngine(5);e6,e4=W.Engine(6),W.Engine(4)
 for kind in ['cross','full','rev']:
  cases=[('good',R,RI,L,LI,False,F(0)),('LL',L,LI,L,LI,False,bias),('LR',L,LI,R,RI,False,-bias)]
  if kind=='full':cases += [('RRref',R,RI,R,RI,True,bias),('LRref',L,LI,R,RI,True,-bias)]
  for i,C in enumerate(cuts):
   A=[C];B=W.reflect(A);AI=BI=[(F(0),F(1))]
   cases += [('upper-LR'+str(i),A,AI,R,RI,False,F(0)),('upper-RL'+str(i),R,RI,A,AI,False,F(0))]
   if kind=='full':cases += [('upper-LRref'+str(i),L,LI,B,BI,False,F(0)),('upper-RLref'+str(i),B,BI,L,LI,False,F(0))]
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
 for name,val in [('h','209/1000'),('H','127/400'),('m','183/250'),('k','627/2500'),('n','1/2'),('hbase','1/4'),('t','24/25'),('q1','41/100'),('q3','12/5'),('bias','-3/1000')]:p.add_argument('--'+name,type=F,default=F(val))
 p.add_argument('--N',type=int,default=16);p.add_argument('--case',default='all');v=p.parse_args();run(v.h,v.H,v.m,v.k,v.n,v.hbase,v.N,v.t,v.q1,v.q3,v.bias,v.case)
