from pathlib import Path
from itertools import combinations
from collections import Counter
from functools import lru_cache
ms=[0]+[1<<i for i in range(6)]+[(1<<i)|(1<<j) for i,j in combinations(range(6),2)]
rows=[tuple(1 if (x&m).bit_count()%2==0 else 2 for m in ms) for x in range(64)]
def basis(vs):
 B={}
 for v in vs:
  v=list(v)
  for i,b in sorted(B.items()):
   if v[i]:q=v[i];v=[(a-q*c)%3 for a,c in zip(v,b)]
  if any(v):
   i=next(i for i,x in enumerate(v) if x);B[i]=[x*v[i]%3 for x in v]
 return B
def red(v,B):
 v=list(v)
 for i,b in sorted(B.items()):
  if v[i]:q=v[i];v=[(a-q*c)%3 for a,c in zip(v,b)]
 return tuple(v)
def canone(z):return tuple(z if next((a for a in z if a),1)==1 else [(2*a)%3 for a in z])
@lru_cache(None)
def test(S):
 B=basis(rows[x] for x in range(64) if S>>x&1)
 t=red([1]+[0]*21,B)
 if not any(t):return len(B),True,[]
 return len(B),False,[x for x in range(64) if not S>>x&1 and canone(red(rows[x],B))==canone(t)]
c=Counter();out=[]
for l in Path('rank8quad.out').read_text().splitlines():
 h,a,b=l.split();a=int(a,16);b=int(b,16);S=a|b;m=S.bit_count();r,z,L=test(S);c[int(h),m,r,z,len(L)]+=1
 if z or L:out.append((int(h),a,b,m,r,z,L))
print('counts',sorted(c.items()));print('remaining',len(out));print('cache',test.cache_info());print('sample',out[:6]);
