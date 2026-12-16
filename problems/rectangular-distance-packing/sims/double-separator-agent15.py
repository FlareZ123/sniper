"""Local exhaustive checks for the anchored double separator theorem."""
from functools import lru_cache

def defect(a,x):
 return sum(1<<j for j in range(x-1,-1,-2))|sum(1<<j for j in range(x+2,a,2))

def check(a):
 U=(1<<a)-1;d=a-2;m=a//2
 @lru_cache(None)
 def transitions(e,old):
  free=U^e;out=[]
  def visit(i,z):
   if i>=a:
    if z:
     v=free^(z|z<<1)
     if not v&v<<1:out.append((v,z))
    return
   visit(i+1,z)
   if i+1<a and (free>>i)&3==3 and not old>>i&1:visit(i+2,z|1<<i)
  visit(0,0);return tuple(out)
 @lru_cache(None)
 def terminals(e,old):
  if not e:return (0,)
  return tuple(sorted({1+r for v,z in transitions(e,old) for r in terminals(v,z)}))
 prefixes={}
 for x in range(a-1):
  layer={(defect(a,x),0)};out=[]
  for L in range(a):
   out.extend((L,v) for v,z in layer)
   layer={w for e,o in layer for w in transitions(e,o)}
   if not layer:break
  prefixes[x]=out
 c1=c2=0
 for x in prefixes:
  for L,e in prefixes[x]:
   if L<m-1:continue
   for y in range(3,d-2):
    for R,f in prefixes[y]:
     if R<m-1 or e&f or a-(e|f).bit_count()!=2:continue
     # positive-gain setting excludes fully alternating masks
     if (U^e)&((U^e)>>1)==0 or (U^f)&((U^f)>>1)==0:continue
     assert L+R+1==2*a-2 and abs(x-y)<=2,(a,x,y,L,R,e,f)
     c1+=1
   free=U^e
   bits=[j for j in range(a) if free>>j&1]
   from itertools import combinations
   for hs in combinations(bits,2):
    f=free^sum(1<<j for j in hs)
    if f&f<<1 or not (U^f)&((U^f)>>1):continue
    for R in terminals(f,0):
     if L+1+R<a:continue
     # R+L+1 is the last run/column pair plus terminal run.
     S=(m-1,m) if a%2==0 else (m,)
     assert min(abs((L+1+R-a)-s) for s in S)<=1,(a,x,L,R)
     assert abs(2*x-d)<=4+a%2,(a,x,L,R)
     c2+=1
 return c1,c2
if __name__=='__main__':
 total=[0,0]
 for a in range(8,21):
  c=check(a);print(a,c,flush=True);total=[x+y for x,y in zip(total,c)]
 print('PASS',total)
