"""Exact incidence cuts after weighted six-class exclusion. No optimizer."""
from itertools import combinations
from math import comb
from pathlib import Path
import sys

def hist(e,V):
 W=216+17*e; E=948-187*e+17*(e*(e-1)-V)
 for h6 in range(min(W//6,18+3*e,(10+V-e*(e-1))//2)+1):
  R=W-6*h6; D=5*R-E
  if not 0<=D<=4*R:continue
  for h5 in range(min(R//5,D//20)+1):
   for h4 in range(min((R-5*h5)//4,(D-20*h5)//12)+1):
    for h3 in range(min((R-5*h5-4*h4)//3,(D-20*h5-12*h4)//6)+1):
     q=D-20*h5-12*h4-6*h3
     if q%2:continue
     h2=q//2;h1=R-5*h5-4*h4-3*h3-2*h2
     if h1<0:continue
     h=(h1,h2,h3,h4,h5,h6)
     if sum(h[:5])>=36-e and sum(h)>=54+e:yield h

def pats(total,cap=18,k=6):
 if total<0 or cap<0:return
 if k==1:
  if total<=cap:yield (total,)
  return
 for n in range(min(total//k,cap)+1):
  for h in pats(total-n*k,cap-n,k-1):yield h+(n,)
def features(p):return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in combinations(range(6),2)))
def rhs(e,h,ts):return (307,*(18*x for x in h),*(comb(x,2) for x in h),*(h[i]*h[j] for i,j in combinations(range(6),2)),*ts,*((e+j+1)*h[j] for j in range(6)))
def columns(ts,unit):
 for t,n in enumerate(ts):
  if not n:continue
  for p in pats(12+17*t):
   if (t==0 and sum(p)<3) or not sum(p[:5]) or (t==1 and p not in unit and sum(p)!=18):continue
   yield features(p)+tuple(int(t==j) for j in range(len(ts)))+tuple(t*x for x in p)
def dot(a,b):
 assert len(a)==len(b)
 return sum(x*y for x,y in zip(a,b))
CUTS=[[-22,-100,-100,-100,84,45,-100,17,37,58,-100,-100,-100,27,100,56,36,65,100,21,31,100,53,-29,96,-47,15,5,100,-100,100,100,100,-100,-100,100],
[111,-100,-42,-100,-100,-37,-96,17,3,36,33,-48,-45,27,39,37,26,41,27,12,-18,45,42,-1,30,-4,24,-34,100,-100,100,-42,100,5,-21,100,100],
[1016,-1000,-212,-170,-1000,-519,-1000,152,-49,-175,333,-450,-475,141,387,368,334,467,-118,79,-151,58,7,-279,-75,-40,592,-283,1000,-1000,1000,-575,1000,1000,-148,1000,1000],
[1016,415,172,26,-980,-749,-1000,-106,-167,163,313,-366,6,-148,57,223,-215,-108,91,708,-153,-338,491,-373,-395,-415,149,-343,1000,-1000,1000,1000,1000,1000,1000,1000,1000]]
if __name__=='__main__':
 unit={tuple(map(int,l.split()[1:7])) for l in Path(sys.argv[1]).read_text().splitlines() if l.startswith('P ')}
 assert len(unit)==367
 for v,y in enumerate(CUTS):
  ts=(241+v,66-2*v,v) if v else (241,66)
  C=list(columns(ts,unit));H=list(hist(3,2*v));B=[rhs(3,h,ts) for h in H]
  assert len(H)==(4686,4111,3176,2149)[v]
  assert len(C)==(461,3527,3527,3527)[v]
  lo=min(dot(y,c) for c in C);hi=max(dot(y,b) for b in B)
  assert lo>=0 and hi<0
  print('PASS',ts,len(H),len(C),lo,hi)
