from rawstats import *
from itertools import permutations
P=[tuple(4*rows[j//4]+((lm[j%4-1] if j%4 else 0)^s[j//4]) for j in range(12)) for rows in permutations(range(3)) for lm in permutations((1,2,3)) for a in range(4) for b in range(4) for s in [(a,b,a^b)]]
assert len(set(P))==576
A=[[add(i,j) for j in range(625)] for i in range(625)]
S=[[sc(x,k) for k in range(5)] for x in range(625)]
def norm(xs,b=()):
 span={0:0}
 for i,x in enumerate(b):
  span={A[y][S[x][k]]:c+5**i*k for y,c in span.items() for k in range(5)}
 n=len(b)
 for x in xs:
  if x not in span:
   old=span; span={A[y][S[x][k]]:c+5**n*k for y,c in old.items() for k in range(5)}; n+=1
 return tuple(span[x]//(5**len(b)) for x in xs)
from functools import lru_cache
@lru_cache(None)
def can(xs):return min(norm(tuple(xs[j] for j in p)) for p in P)
shapes=[(1,1,5,5,25,25,31,31,26,26,30,30),(1,1,5,5,25,25,31,31,26,26,120,120),(1,1,5,20,25,25,34,121,29,101,30,30),(1,1,5,22,25,27,106,109,101,26,105,47)]
assert [can(s) for s in shapes]==shapes
assert can((17,17,23,23,55,55,80,80,68,68,93,93))==shapes[0]
for f in ['raw77/direct-domains77.txt','rawone/case-01/direct-domains.out','rawzero/case-01/direct-domains.out']:
 c=Counter(); e=defaultdict(list)
 for i,(y,d) in enumerate(parse(f)):
  b,_=basis(sub(x,yy) for yy,dd in zip(y,d) for x in dd)
  if len(b)==1:
   s=can(norm(y,b));assert s in shapes;c[s]+=1;e[s].append(i)
  else:e['exception'].append(i)
 print(f,'shapes',len(c),'exception',len(e['exception']),flush=True)
 for s,n in c.most_common():print(n,s,'eg',e[s][0], 'known',s in shapes,flush=True)
 print('exception indices',e['exception'],flush=True)
