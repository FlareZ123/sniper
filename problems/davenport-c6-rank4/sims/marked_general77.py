#!/usr/bin/env python3
# All one-outlier multiplicity orbits not covered by the three-pure-high search.
from itertools import permutations, product, combinations
from collections import Counter, defaultdict
from quotient_fiber31 import span2, packing
G=list(range(4,16))
AUT=[]
for A in permutations([1,2,3]):
 for B in permutations([1,2,3]):
  for s,t in product(range(4),repeat=2):
   sh=[0,s,t,s^t]; low=[0,*B];high=[0,*A]
   AUT.append(tuple(((high[g>>2]<<2)|(low[g&3]^sh[g>>2]))-4 for g in G))
STAB=[p for p in AUT if p[0]==0]
assert len(set(AUT))==576 and len(STAB)==48

def tails(n,s):
 if n==0:
  if s==0:yield ()
  return
 for a in range(max(0,s-3*(n-1)),min(3,s)+1):
  for b in tails(n-1,s-a):yield (a,)+b

def pack(m):return sum(x<<(2*i) for i,x in enumerate(m))
def unpack(x):return tuple((x>>(2*i))&3 for i in range(12))

def patterns():
 for t in (1,2,3):
  S=set()
  stat=Counter()
  for b in tails(11,13-t):
   m=(t,)+b
   H=[i for i in range(12) if 2*m[i]+1-(i==0)>=5]
   if len(H)>3 or len(span2(G[i] for i in H))!=2**len(H):stat['binary_high']+=1;continue
   if len(H)==3 and t in (1,3):stat['covered']+=1;continue
   S.add(pack(m))
  stat['raw']=len(S)
  while S:
   m=unpack(min(S));S.difference_update(sum(m[i]<<(2*j) for i,j in enumerate(p)) for p in STAB)
   H=[i for i in range(12) if 2*m[i]+1-(i==0)>=5]
   stat['orbits']+=1
   if max((packing(m,A) for k in range(1,len(H)+1) for A in combinations(H,k)),default=0)>=18:stat['packing']+=1;continue
   profile=''.join(str(m[i]) for i in sorted(H,key=lambda i:-m[i]))
   stat['survives']+=1
   yield f'{t}_{profile or "none"}', ''.join(map(str,m))+' 4'
  print('mark',t,dict(stat))

if __name__=='__main__':
 out=defaultdict(list)
 for p,row in patterns():out[p].append(row)
 for p,rows in sorted(out.items()):
  name='general_'+p+'.txt';open(name,'w').write('\n'.join(rows)+'\n');print(name,len(rows))
