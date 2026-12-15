from fractions import Fraction as F
from time import time

def pos(x):return max(F(0),x)
def err(tu,rl,ru,yl,yu,d):
 E=(ru-1)*(yu*yu if ru>=1 else yl*yl)/2+ru/4-1/(4*ru)+ru*yu*tu/2
 E+=max(F(0),2*ru-1)/(4*ru)*(2*ru*yu*tu/d)
 E+=2*ru*yu*yu*tu+ru*pos(1-yl+3*yu*tu)**2
 E+=(2*ru*yu/d)**2*(3*tu+tu*tu)/6
 return E

def cert(box,lane):
 (tl,tu),(rl,ru),(yl,yu)=box
 if lane==1:
  ru=min(ru,1/(1+yl*tl));yu=min(yu,1/(1+tl))
  if rl>ru or yl>yu:return True
  s=max((1-ru)/tu,rl*yl);u=max((1-yu)/tu,yl)
  G=s*(F(1,6)-10*tu/3)+rl*u*(F(1,2)-(1-yl)/6-10*tu/3)+(1-yu*yu)/2
  return G>err(tu,rl,ru,yl,yu,1)
 if lane==2:
  rl=1/(1-yl*tl);ru=1/(1-yu*tu);yu=min(yu,1/(1+tl))
  if yl>yu:return True
  u=max((1-yu)/tu,yl);xu=ru*yu;xl=rl*yl
  G=xl*(F(1,3)-(1-yl)/6)+max(F(0),rl*u-xu)*(F(1,2)-(1-yl)/6-10*tu/3)+(1-yu*yu)/2
  return G>err(tu,rl,ru,yl,yu,1)
 if lane==3:
  s=(1-ru)/tu;u=(1-yu)/tu
  G=F(1,3)+s*(F(1,6)-11*tu/3)+rl*u*(F(1,2)-(1-yl)/6-11*tu/3)+(1-yu*yu)/2
  return G>err(tu,rl,ru,yl,yu,2)
 if lane==4:
  G=(1-1/yl)/(6*tu)+F(4,3)-yu-(yu*yu-1)/2
  return G>err(tu,F(1),F(1),yl,yu,2)

def run(low=F(64),high=F(256)):
 for lane in range(1,5):
  y=(F(3,5),F(1)) if lane!=4 else (F(1),F(7,5))
  r=(F(1),F(1)) if lane in (2,4) else (F(1,2),F(1))
  stack=[(((1/high,1/low),r,y),0)];n=0;t=time();deep=0
  while stack:
   box,dep=stack.pop();n+=1;deep=max(deep,dep)
   if cert(box,lane):continue
   if n>100000 or dep>70:print('UNRESOLVED small',lane,box,n,dep);return False
   widths=[(box[0][1]-box[0][0])*low,box[1][1]-box[1][0],box[2][1]-box[2][0]]
   i=max(range(3),key=lambda j:widths[j]);l,r=box[i];m=(l+r)/2
   for x in [(l,m),(m,r)]:b=list(box);b[i]=x;stack.append((tuple(b),dep+1))
  print('PASS b2 small lane',lane,n,'depth',deep,'secs',time()-t)
 return True
if __name__=='__main__':assert run()
