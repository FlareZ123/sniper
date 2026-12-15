from fractions import Fraction as F
from time import time
import argparse

def J(y):return 1-y+y*y/3 if y<=1 else 1/(3*y)
def pos(x):return max(F(0),x)
def cert(box):
 (tl,tu),(rl,ru),(yl,yu)=box
 ru=min(ru,1/(1-yu*tu/3))
 if rl>ru:return True
 xl,xu=rl*yl,ru*yu
 E=(ru-1)*(yu*yu if ru>=1 else yl*yl)/2+ru/4-1/(4*ru)+ru*yu*tu/2
 E+=max(F(0),2*ru-1)/(4*ru)*(2*ru*yu*tu/3)
 E+=2*ru*yu*yu*tu+ru*pos(1-yl+3*yu*tu)**2
 E+=(2*ru*yu/3)**2*(3*tu+tu*tu)/6
 C=(yu*yu-1)/2
 def lead(x):return x/(tu if x>=0 else tl)
 G4=lead(rl*(F(2,3)-J(yl)/2)-F(1,2))+F(4,3)-8*xu/9-C
 if G4>E:return True
 if yl>=F(3,5):
  Gi=lead(F(1,6)-ru*J(yl)/2)+10*xl/9-F(4,3)-C
  if Gi>E:return True
 if xu<=1:
  if yu<=1:
   w=(1-yu-yu*yu)/6;gl=F(1,6)+(rl if w>=0 else ru)*w
  else:gl=(4-ru)/(6*yu)-F(1,2)
  GL=lead(gl)+34*xl/9-F(10,3)-C
  if GL>E:return True
 return False

def run(Hmin,Hmax,Ymin,Ymax,maxnodes=1000000):
 root=[((1/Hmax,1/Hmin),(F(1,2),1/(1-Ymax/(3*Hmin))),(Ymin,min(Ymax,F(1))))]
 if Ymax>1:root.append(((1/Hmax,1/Hmin),(F(1,2),1/(1-Ymax/(3*Hmin))),(max(Ymin,F(1)),Ymax)))
 stack=[(x,0) for x in root if x[2][0]<=x[2][1]];n=0;t=time();deep=0
 while stack:
  box,dep=stack.pop();n+=1;deep=max(deep,dep)
  if cert(box):continue
  if n>maxnodes or dep>75:
   print('UNRESOLVED',box,'nodes',n,'depth',dep,'secs',time()-t);return False
  widths=[(box[0][1]-box[0][0])*Hmin,(box[1][1]-box[1][0]),box[2][1]-box[2][0]]
  i=max(range(3),key=lambda j:widths[j]);l,r=box[i];m=(l+r)/2
  for x in [(l,m),(m,r)]:b=list(box);b[i]=x;stack.append((tuple(b),dep+1))
 print('PASS b2 scalar',Hmin,Hmax,Ymin,Ymax,n,'depth',deep,'secs',time()-t);return True
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--low',default='64');p.add_argument('--H',default='256');p.add_argument('--yl',default='3/5');p.add_argument('--yu',default='7/5');a=p.parse_args();assert run(F(a.low),F(a.H),F(a.yl),F(a.yu))
