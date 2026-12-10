#!/usr/bin/env python3
# Exact minimum degree-16 profile classes in the full 38-position code.
from itertools import product
from collections import defaultdict, Counter
W=[tuple(i for i in range(12) if (w&(i+4)).bit_count()%2) for w in range(16)]
ROWS=defaultdict(list)
for a in product(range(-2,4),repeat=4):
 r=sum(a)
 if not -1<=r<=5:continue
 A=tuple(sum((-1)**((u&b).bit_count()%2)*a[b] for b in range(4)) for u in (1,2,3))
 if all(-3<=v<=3 for v in A):ROWS[r].append((a,A))

def profiles():
 for r in range(-1,6):
  for s in range(-1,6):
   t=3-r-s
   if t not in ROWS:continue
   for (a,A),(b,B),(c,C) in product(ROWS[r],ROWS[s],ROWS[t]):
    if any(min(u+v+w,u-v-w,-u+v-w,-u-v+w)<-3 for u,v,w in zip(A,B,C)):continue
    d=a+b+c
    if any(2*sum(d[i] for i in q)>len(q) for q in W):continue
    yield d

def orbits():
 S=set(profiles());print('profiles',len(S))
 out=[]
 while S:
  d=min(S);orb=tuple(sorted(tuple(1-d[i] if i in q else d[i] for i in range(12)) for q in W if 2*sum(d[i] for i in q)==len(q)))
  assert all(q in S for q in orb)
  # no fixed mark
  S.difference_update(orb);out.append(orb)
 print('orbits',len(out),'sizes',Counter(map(len,out)))
 return out

def feasible(orb,m):
 return all(-m[i]<=orb[0][i]<=m[i]+1-(i==0) for i in range(12))

if __name__=='__main__':
 O=orbits()
 with open('full_profiles.txt','w') as f:
  for o in O: f.write(str(len(o))+' '+' '.join(str(v) for d in o for v in d)+'\n')
