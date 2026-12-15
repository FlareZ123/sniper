#!/usr/bin/env python3
"""Census the four-outside kernel ranks and unique dependency circuits."""
from collections import Counter, defaultdict
import itertools as it
import sys
P=[1,3,9,27,81];N=243
A=[[sum(p*((a//p+b//p)%3) for p in P) for b in range(N)] for a in range(N)]
neg=[A[x][x] for x in range(N)]
D=[[sum((a//p%3)*(b//p%3) for p in P)%3 for b in range(N)] for a in range(N)]
def cf(a):
 q=[0]*N;q[0]=1
 for x in a:
  old=q;q=[(old[t]-old[A[t][neg[x]]])%3 for t in range(N)]
 return q
def span(B):
 s={0}
 for x in B:s|={A[y][x] for y in s}|{A[y][neg[x]] for y in s}
 return s
hist=Counter();groups=defaultdict(list);mult=Counter()
for line in open(sys.argv[1]):
 if not line[0].isdigit():continue
 a=P+list(map(int,line.split()[:4]));q=cf(a);l=sum(p*((q[p]-1)%3) for p in P)
 assert all(q[t]==(1+D[l][t])%3 for t in range(N))
 b=[D[l][x] for x in a];m=sum(x!=0 for x in b);mult[m]+=1
 if m!=4:continue
 B=[x for x,v in zip(a,b) if v==0];E=[x for x,v in zip(a,b) if v];ones=b.count(1)
 assert len(B)==5 and ones in (1,4)
 s=span(B);assert len(s)==81
 rel=[]
 for x in it.product(range(3),repeat=5):
  if not any(x):continue
  y=0
  for t,c in zip(B,x):y=A[y][t if c==1 else neg[t] if c==2 else 0]
  if y==0:rel.append(x)
 assert len(rel)==2
 z=rel[0];p,q=sorted((z.count(1),z.count(2)));assert p>0
 hist[(ones,p,q)]+=1;groups[(ones,p,q)].append((a,B,E,l))
assert dict(mult)=={1:122,3:503,4:75,5:865,6:216,7:785,8:154,9:324}
assert dict(hist)=={(1,1,1):18,(1,1,2):15,(1,1,3):5,(1,1,4):2,(1,2,2):6,(1,2,3):4,(4,1,1):10,(4,1,2):6,(4,1,3):2,(4,1,4):2,(4,2,2):3,(4,2,3):2}
print('multiplicity',sorted(mult.items()))
print('four-outside circuit pattern (number beta-one, relation counts p,q):',sorted(hist.items()))
for k,v in sorted(groups.items()):print(k,'example',v[0])
