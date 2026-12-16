#!/usr/bin/env python3
# Exact minimum degree-16 profile classes in the 37-position punctured code.
from itertools import product
from collections import defaultdict, Counter
W=[tuple(i for i in range(12) if (w&(i+4)).bit_count()%2) for w in range(16)]
# At type 0 (mark), n=2m, so min inequality is 2*delta(W) <= |W|-1_{0 in W}.
# Walsh row contrast inequalities bound every delta to [-2,3], as for unpunctured code.
# Generate all unpunctured min profiles first; then test stricter punctured inequalities.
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
    if any(2*sum(d[i] for i in q)>len(q)-(0 in q) for q in W):continue
    yield d

def orbits():
 S=set(profiles());print('profiles',len(S))
 out=[]
 while S:
  d=min(S);orb=tuple(sorted(tuple(1-d[i] if i in q else d[i] for i in range(12)) for q in W if 2*sum(d[i] for i in q)==len(q)-(0 in q)))
  assert all(q in S for q in orb)
  assert all(q[0]==d[0] for q in orb)
  S.difference_update(orb);out.append(orb)
 print('orbits',len(out),'sizes',Counter(map(len,out)))
 return out

def feasible(orb,m):
 return all(-m[i]<=orb[0][i]<=m[i]+1-(i==0) for i in range(12))

if __name__=='__main__':
 import sys
 O=orbits()
 assert len(O)==322 and sum(map(len,O))==1047
 assert Counter(map(len,O))=={1:28,2:56,3:94,4:106,5:27,6:11}
 G=[o for o in O if all(set(d)<={0,1} for d in o)]
 assert len(G)==68
 print('ordinary cubic classes',len(G),'unbalanced classes',len(O)-len(G))
 m=(2,)+(1,)*11
 F=[o for o in O if feasible(o,m)]
 assert len(F)==322
 mask=1918
 def excess(o):return min(sum(d[i] for i in range(12) if mask>>i&1) for d in o)
 old=max(excess(o) for o in G if len(o)==1)
 new=max(excess(o) for o in F)
 assert old==3 and new==4
 print('strict abstract capacity gain',mask,old,new)
 if '--write' in sys.argv:
  with open('punctured_profiles77.txt','w') as f:
   for o in O:
    f.write(str(len(o))+' '+' '.join(str(v) for d in o for v in d)+'\n')
