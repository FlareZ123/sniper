#!/usr/bin/env python3
"""Exact rational image certificates for separated high-degree defects and tightened P."""
import json,math
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from golden_two_defect_agent4 import NORMALS as OLD_NORMALS,CONSTANTS as OLD_CONSTANTS,SCALE,BETA,ONE,add,neg,mul,scale,div,rat,exp_point,sincos_point
NORMALS=OLD_NORMALS
def hull(points):
 p=sorted(set(points));assert len(p)>=3
 def cross(o,a,b):return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
 out=[]
 for x in p:
  while len(out)>=2 and cross(out[-2],out[-1],x)<=0:out.pop()
  out.append(x)
 low=out[:-1];out=[]
 for x in reversed(p):
  while len(out)>=2 and cross(out[-2],out[-1],x)<=0:out.pop()
  out.append(x)
 return low+out[:-1]
def polygon(cs):
 assert len(cs)==len(NORMALS) and all(c>0 for c in cs)
 rows=[(a,b,F(c,10000)) for (a,b),c in zip(NORMALS,cs)];p=[]
 for j,(a,b,c) in enumerate(rows):
  for d,e,f in rows[:j]:
   t=a*e-b*d
   if not t:continue
   x=(c*e-b*f)/t;y=(a*f-c*d)/t
   if all(a*x+b*y<=c for a,b,c in rows):p.append((x,y))
 return hull(p)
@lru_cache(maxsize=200000)
def log_small(q):
 assert 1<=q<=2
 t=rat((q-1)/(q+1));tt=mul(t,t);term=t;v=t
 for j in range(1,32):
  term=mul(term,tt);v=add(v,div(term,2*j+1))
 assert F(2,65)*F(1,3)**65/F(8,9)*SCALE<1
 return add(scale(v,2),(-1,1))
@lru_cache(maxsize=200000)
def log_point(q):
 assert q>0
 k=0
 while q<1:q*=2;k-=1
 while q>2:q/=2;k+=1
 return add(log_small(q),scale(log_small(F(2)),k))
@lru_cache(maxsize=200000)
def atan_small(q):
 assert abs(q)<=F(1,2)
 t=rat(q);tt=neg(mul(t,t));term=t;v=t
 for j in range(1,48):
  term=mul(term,tt);v=add(v,div(term,2*j+1))
 assert F(1,2)**97/F(97)*SCALE<1
 return add(v,(-1,1))
PI=add(scale(atan_small(F(1,5)),16),scale(atan_small(F(1,239)),-4))
@lru_cache(maxsize=200000)
def atan_point(q):
 if q<0:return neg(atan_point(-q))
 if q<=F(1,2):return atan_small(q)
 if q>2:return add(div(PI,2),neg(atan_small(1/q)))
 return add(div(PI,4),atan_small((q-1)/(q+1)))
def log_message(x,y):
 s,c=sincos_point(y);a=mul(BETA,exp_point(-x));re=add(ONE,mul(a,s));im=mul(a,c)
 if re[0]<=0:return None,re,a
 norm=add(mul(re,re),mul(im,im));assert norm[0]>0
 r=(log_point(F(norm[0],SCALE))[0],log_point(F(norm[1],SCALE))[1]);r=div(r,2)
 qs=[F(u,v) for u in im for v in re]
 phi=(atan_point(min(qs))[0],atan_point(max(qs))[1]);return (r,phi),re,a
def image_check(cs,out,maxdepth=30):
 pts=polygon(cs);assert len(out)==len(NORMALS) and all(c>0 for c in out)
 stats=[0,0];margin=[None,None]
 def rec(p,q,depth):
  x=(p[0]+q[0])/2;y=(p[1]+q[1])/2
  d=(abs(p[0]-q[0])+abs(p[1]-q[1]))/2
  z,re,a=log_message(x,y)
  M=F(mul(BETA,exp_point(-min(p[0],q[0])))[1],SCALE)
  wlo=F(re[0],SCALE)-M*d
  if wlo>0 and z is not None:
   err=M*d/wlo
   slack=min(F(c,10000)-F(add(scale(z[0],a),scale(z[1],b))[1],SCALE)-(abs(a)+abs(b))*err for (a,b),c in zip(NORMALS,out))
   if slack>0:
    stats[0]+=1;stats[1]=max(stats[1],depth)
    margin[0]=wlo if margin[0] is None else min(margin[0],wlo)
    margin[1]=slack if margin[1] is None else min(margin[1],slack)
    return
  assert depth<maxdepth,(cs,out,p,q,depth,wlo)
  mid=(x,y);rec(p,mid,depth+1);rec(mid,q,depth+1)
 for p,q in zip(pts,pts[1:]+pts[:1]):rec(p,q,0)
 return stats,[float(x) for x in margin]
def verify(data):
 global NORMALS
 NORMALS=OLD_NORMALS
 for case in data['separated']:
  d=case['degree'];qs=case['polygons'];assert len(qs)==d-2 and all(a<=b for a,b in zip(qs[-1],OLD_CONSTANTS))
  cs=[(d-1)*c for c in OLD_CONSTANTS];total=0
  for j,q in enumerate(qs):
   s,m=image_check(cs,q);total+=s[0]
   print('PASS',d,j,s,m,flush=True)
   cs=[3*a+b for a,b in zip(OLD_CONSTANTS,q)]
  print('EXACT PASS',d,'radius',len(qs)-1,'leaves',total,flush=True)
 D=data['tight'];assert D['scale']==10000
 NORMALS=tuple(map(tuple,D['normals']));c=tuple(D['constants']);assert len(NORMALS)==40
 print('TIGHT EXACT PASS',image_check([4*x for x in c],c),flush=True)
 # Root zero requires x=log beta, y=-pi/2+2k*pi in 11P.
 # Vertical facets leave only k=0,1. beta<2/3 gives -log beta>1/3;
 # pi>3.14 via exact Machin interval. The (-1,-1) and (-1,1) facets contradict.
 D=dict(zip(NORMALS,c));assert BETA[1]*3<2*SCALE
 assert F(PI[0],SCALE)>F(314,100)
 assert F(11*D[0,-1],10000)<F(5*314,200)
 assert F(11*D[0,1],10000)<F(7*314,200)
 assert F(11*D[-1,-1],10000)<F(1,3)+F(314,200)
 assert F(11*D[-1,1],10000)<F(1,3)+F(3*314,200)
 print('ROOT CAP 11 EXACT PASS',flush=True)
if __name__=='__main__':
 data=json.loads(Path(__file__).with_name('golden_separated_defect_cert_agent4.json').read_text())
 assert [c['degree'] for c in data['separated']]==[6,7,8,9]
 verify(data)
