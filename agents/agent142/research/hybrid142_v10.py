#!/usr/bin/env python3
"""Hybrid unbounded-q certificate. Domain q>=qmin, q+2<=m<=2q+1,
low<=h<=high, h<=m-1. Node or exact fallback cap is not a proof cutoff.
"""
from fractions import Fraction as F
from math import ceil,floor
from functools import lru_cache
import argparse,time
from feedback142_v9 import geom
from phasefree142_v9 import check
from broad142_v9 import check as broad_check
from exact_erosion142_v9 import run as exact_run

@lru_cache(maxsize=256)
def exact(q,m,k,l,r):return exact_run(q,m,k,l,r)

def tighten(box):
 (rl,ru),(ul,uu),(el,eu),(l,r)=box
 if el>0:r=min(r,ru/el-1)
 if l>r:return None
 eu=min(eu,ru/(l+1),F(1,ceil(l/2)))
 rl=max(rl,1+2*el,el*(l+1));ru=min(ru,2+eu)
 if rl>ru or el>eu or uu*ru<el:return None
 ul=max(ul,el/ru)
 if ul>uu:return None
 return ((rl,ru),(ul,uu),(el,eu),(l,r))

def d_lower(G,r,K):
 rl,ru,ul,uu,el,eu,H,B,T,S=G
 d=1-eu+1/r
 for j in range(1,K+1):
  n=min(1-eu,H[j]-2*eu)
  if n>=0:d=max(d,n+min(1+1/r,F(j+1)/r,F(1,2)+F(j+1,2)/r))
  j0=ceil(min(2*r+1,r+1+j))
  n=max((H[j]-1)/(j0+1)-2*eu,(H[j]-1-(j0-1)*ru*uu)/2-2*eu)
  if n>=0:d=max(d,n+min(2+1/r,1+F(j)/r))
 return d

def pos(x):return max(F(0),x)
def primitive(x,C,T):
 if x<=0:return F(0)
 z=T/C
 return C*(x*x-pos(x-z)**2)/2

def coarse(G,l,r,K,Q=None):
 rl,ru,ul,uu,el,eu,H,B,T,S=G;R=F(2,3)-eu*eu/6
 d=d_lower(G,r,K)
 base=F(1,2)/l+(1-el)/2;upper=base
 N=ceil(l)
 for j in range(1,N+1):
  w=min(F(1),l-j+1)/l;base+=w*B[j];upper+=w*(min(B[j]+T[j],Q[j]) if Q is not None else B[j]+T[j])
 if upper<=R*d:return True
 A=d-1+2*eu;v=base
 for j in range(1,N+1):
  if not S[j] or not T[j]:continue
  x=F(j-1)/l;y=min(F(j)/l,F(1));C=S[j]/2
  v+=primitive(A-x,C,T[j])-primitive(A-y,C,T[j])
 return v<=R*d

def rho_coarse(G,l,r,K,Q):
 rl,ru,ul,uu,el,eu,H,B,T,S=G;R=F(2,3)-eu*eu/6
 A=sum(min(F(1),l-j+1)*Q[j] for j in range(1,ceil(l)+1))/l
 slope=(A+el/2)/ru;base=F(1,2)/l+F(1,2)
 if ul>=F(1,3):
  # d1<=2. Subtract exact T1,T2 using convex tangent lower bounds.
  extra=2*B[floor(l)]/l; ts=F(0);ti=F(0)
  mid=(rl+ru)/2
  for w in (F(1),1-uu):
   if mid*w>1+eu:
    tv=(mid*w-1-eu)*(mid*w-1)/(2*mid)
    der=(w*w-(1+eu)/(mid*mid))/2
    ti+=tv-der*mid;ts+=der
  if (ti+ts*mid)/r>extra:
   base+=extra-ti/r;slope-=ts/r
 intervals=[]
 def add(forms):
  lo,hi=rl,ru
  for a,b in forms:
   if b>0:lo=max(lo,-a/b)
   elif b<0:hi=min(hi,-a/b)
   elif a<0:return
   if lo>hi:return
  intervals.append((lo,hi))
 add(((R*(1+1/r)-base+(1-R)*el,-slope),))
 for j in range(1,K+1):
  cap=min(1+1/r,F(j+1)/r,F(1,2)+F(j+1,2)/r)
  add(((R*(cap+1)-base+(1-R)*el,-slope),
       (R*cap-base+(1-2*R)*eu,R*H[j]/rl-slope)))
 if not intervals:return False
 end=rl
 for lo,hi in sorted(intervals):
  if lo>end:return False
  end=max(end,hi)
  if end>=ru:return True
 return False

def singleton(G):
 rl,ru,ul,uu,el,eu,*_=G
 if rl==ru and ul==uu and el==eu and el>0:
  q=1/el;m=rl*q;k=ul*m
  if q.denominator==m.denominator==k.denominator==1:return int(q),int(m),int(k)
 return None

def run(qmin,low,high,maxnodes,depth,exact_cap):
 assert qmin>=25 and 1<=low<=high
 root=((F(1),2+F(1,qmin)),(F(0),F(1,2)),(F(0),F(1,qmin)),(low,high))
 stack=[(root,0)];n=leaves=deep=coarsepass=precisepass=exactpass=0;start=time.time()
 while stack:
  box,dep=stack.pop();n+=1;deep=max(deep,dep)
  if n%500==0:print('nodes',n,'leaves',leaves,'coarse',coarsepass,'precise',precisepass,'exact',exactpass,'stack',len(stack),'depth',deep,'sec',round(time.time()-start,1),'u',tuple(float(x) for x in box[1]),'h',tuple(float(x) for x in box[3]),flush=True)
  if n>maxnodes:raise RuntimeError('node cap')
  box=tighten(box)
  if box is None:leaves+=1;continue
  (rl,ru),(ul,uu),(el,eu),(l,r)=box
  # Proven rescaled two-chain theorem, all integer displacements.
  if l>=64 and r<=256 and l*(1-2*uu)>=F(3,5) and r*(1-2*ul)<=F(7,5):
   leaves+=1;exactpass+=1;continue
  K=ceil(l)+1
  GQ=geom(box[:3],K,True)
  if GQ is None:leaves+=1;continue
  G,Q=GQ[:10],GQ[10]
  sg=singleton(G)
  if sg is not None:
   q,m,k=sg;r=min(r,F(m-1))
   if l>r:leaves+=1;continue
  if rho_coarse(G,l,r,K,Q) or coarse(G,l,r,K,Q):leaves+=1;coarsepass+=1;continue
  K2=ceil(r)+1
  if K2!=K:
   GQ=geom(box[:3],K2,True);G,Q=GQ[:10],GQ[10]
  if broad_check(G,Q,l,r,K2):leaves+=1;precisepass+=1;continue
  half=floor(2*l)
  if r<=F(half+1,2):
   K2=ceil(r)+1
   if check(G,l,r,half//2,K2,maxdepth=depth):leaves+=1;precisepass+=1;continue
  # The analytic displacement-two theorem handles these exact geometries.
  if sg is not None and sg[1]%4==0 and sg[2]==sg[1]//2-1 and sg[0]>=sg[1]//2+1 and l>=sg[1]//2:
   leaves+=1;exactpass+=1;continue
  if sg is not None and sg[0]<=exact_cap and r-l<=4:
   if not exact(*sg,l,r):return False
   leaves+=1;exactpass+=1;continue
  rl,ru,ul,uu,el,eu,*_=G
  box=((rl,ru),(ul,uu),(el,eu),(l,r))
  widths=[ru-rl,(uu-ul)*l,(eu-el)*4,(r-l)/l]
  i=max(range(4),key=lambda j:widths[j]);lo,hi=box[i]
  if dep>100 or lo==hi:
   print('UNRESOLVED hybrid',box,'singleton',sg,'depth',dep,flush=True);return False
  mid=(lo+hi)/2
  if i==3 and hi-lo>F(1,2):
   cut=F(round(2*mid),2)
   if lo<cut<hi:mid=cut
  for interval in [(lo,mid),(mid,hi)]:
   b=list(box);b[i]=interval;stack.append((tuple(b),dep+1))
 print('PASS hybrid',low,high,'nodes',n,'leaves',leaves,'coarse',coarsepass,'precise',precisepass,'exact',exactpass,'depth',deep,'sec',round(time.time()-start,2),flush=True);return True

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--qmin',type=int,default=25);p.add_argument('--low',default='16');p.add_argument('--H',default='256');p.add_argument('--maxnodes',type=int,default=300000);p.add_argument('--depth',type=int,default=2);p.add_argument('--exact-cap',type=int,default=512);a=p.parse_args();assert run(a.qmin,F(a.low),F(a.H),a.maxnodes,a.depth,a.exact_cap)
