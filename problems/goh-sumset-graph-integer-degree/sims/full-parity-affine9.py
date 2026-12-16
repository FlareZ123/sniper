from math import gcd
from collections import Counter
from functools import lru_cache
@lru_cache(None)
def G(p,x,y,u):
 return min(x*y,min(x,y)*u,x*y-max(k*(min(p,x+y-k)-u) for k in range(min(x,y)+1)))
def lb(p,x,y):return min(p,x+y-1) if min(x,y)>0 else 0
N=Counter();bad=[]
for j in range(17,100,2):
 if gcd(j,15015)>1:continue
 # No composite j in this range (minimum odd admissible composite is 289).
 for v in range(1,j):
  q=2*j;s=j+v;u=j-v
  for t in range(1,u+1):
   for b in range((8*j-17)*s//(68*t)+1,v-(t+1)//2+j//17+1):
    if 17*b<=q:continue
    N['rows']+=1
    for c in range(t+1,s-2*b+1):
     ell=s-2*b-c+1
     if not 1<=ell<min(b-1,t-1):continue
     for b0 in range(b+1):
      b1=b-b0
      for c0 in range(c//2,c+1):
       c1=c-c0
       if c0<c1 or max(b0+c0,b1+c1)>j:continue
       a0=b0+c0;a1=b1+c1
       if a0==0 or a1==0:continue
       for proper in (0,1):
        N['split']+=1
        pairs=[(a0,b0),(a1,b1)] if proper==0 else [(a0,b1),(a1,b0)]
        if max(lb(j,x,y) for x,y in pairs)>v:continue
        cs=(c0,c1)
        if any(ci and (min(cs[i^proper],u)<t or G(j,ci,cs[i^proper],u)<ci*t) for i,ci in enumerate(cs)):continue
        N['survivors']+=1;bad.append((j,v,t,b,c,b0,b1,c0,c1,proper))
print(N);print(*bad,sep='\n');assert not bad
assert N['rows']==15 and N['split']==69038
