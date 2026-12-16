# Canonicalize masks under exact affine stabilizer of the marked eight-site row.
from itertools import permutations
from collections import Counter
from functools import lru_cache
import sys
q=17
@lru_cache(None)
def stabilizer(S):
 P=[(i//17,i%17) for i in S];ss=set(P);p0,p1=P[:2];p2=next(p for p in P[2:] if ( (p1[0]-p0[0])*(p[1]-p0[1])-(p1[1]-p0[1])*(p[0]-p0[0]) )%17)
 x,y=(p1[0]-p0[0])%17,(p1[1]-p0[1])%17;X,Y=(p2[0]-p0[0])%17,(p2[1]-p0[1])%17
 inv=pow((x*Y-y*X)%17,-1,17);out=[]
 for r0,r1,r2 in permutations(P,3):
  u,v=(r1[0]-r0[0])%17,(r1[1]-r0[1])%17;U,V=(r2[0]-r0[0])%17,(r2[1]-r0[1])%17
  if (u*V-v*U)%17==0:continue
  a,b,c,d=((u*Y-U*y)*inv%17,(U*x-u*X)*inv%17,(v*Y-V*y)*inv%17,(V*x-v*X)*inv%17)
  e,f=(r0[0]-a*p0[0]-b*p0[1])%17,(r0[1]-c*p0[0]-d*p0[1])%17
  if {( (a*s+b*t+e)%17,(c*s+d*t+f)%17) for s,t in P}!=ss:continue
  g=[]
  for i in range(18):
   xx,yy=(1,0) if i==17 else ((-i)%17,1)
   u,v=(a*xx+b*yy)%17,(c*xx+d*yy)%17
   g.append(17 if not v else -u*pow(v,-1,17)%17)
  assert len(set(g))==18;out.append(tuple(g))
 return list(set(out))
def move(mask,g):
 return sum(1<<g[i] for i in range(18) if mask>>i&1)
stat=Counter();seen=set()
for l in sys.stdin:
 a=l.split();k=int(a[0]);S=tuple(map(int,a[1:9]));mask=int(a[9]);stat[k,0]+=1
 key=(S,mask);g=stabilizer(S);c=min(move(mask,t) for t in g)
 if (k,S,c) in seen:continue
 seen.add((k,S,c));stat[k,1]+=1;print(l,end='')
for k in range(5):print(k,stat[k,0],stat[k,1],file=sys.stderr)
