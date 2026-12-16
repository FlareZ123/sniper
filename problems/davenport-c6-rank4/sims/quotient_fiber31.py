#!/usr/bin/env python3
from itertools import combinations, product, permutations
from collections import Counter
from functools import lru_cache

G=list(range(4,16))

def span2(vs):
 s={0}
 for v in vs:s|={x^v for x in s}
 return frozenset(s)

@lru_cache(None)
def squarefree_blocks(vs):
 if not vs:return 0
 a=vs[0]; n=len(vs);best=-100
 for mask in range(1<<(n-1)):
  x=a;rest=[]
  for i,v in enumerate(vs[1:]):
   if mask>>i&1:x^=v
   else:rest.append(v)
  if x==0:best=max(best,1+squarefree_blocks(tuple(rest)))
 assert best>=1
 return best

def packing(m,removed):
 W=span2(G[i] for i in removed)
 cnt=Counter()
 for i,g in enumerate(G):
  cnt[min(g^w for w in W)]+=2*m[i]+1-5*(i in removed)
 z=cnt.pop(0,0)
 base=z+sum(v//2 for v in cnt.values())
 odd=tuple(sorted(g for g,v in cnt.items() if v%2))
 return base+squarefree_blocks(odd)

def reps():
 def pack(x):return sum(v<<(2*i) for i,v in enumerate(x))
 def unpack(x):return tuple((x>>(2*i))&3 for i in range(12))
 S=set()
 for k in range(1,4):
  for H in combinations(range(12),k):
   if len(span2(G[i] for i in H))!=2**k:continue
   for h in product((2,3),repeat=k):
    z=sum(v-1 for v in h)-1
    if not 0<=z<=12-k:continue
    for Z in combinations([i for i in range(12) if i not in H],z):
     q=[1]*12
     for i,v in zip(H,h):q[i]=v
     for i in Z:q[i]=0
     assert sum(q)==13
     S.add(pack(q))
 print('raw independent patterns',len(S))
 assert len(S)==176232
 AUT=[]
 for A in permutations([1,2,3]):
  for B in permutations([1,2,3]):
   for s,t in product(range(4),repeat=2):
    shifts=[0,s,t,s^t]; low=[0,*B];high=[0,*A]
    AUT.append(tuple(((high[g>>2]<<2)| (low[g&3]^shifts[g>>2]))-4 for g in G))
 assert len(set(AUT))==576
 while S:
  a=min(S);v=unpack(a);yield v
  S.difference_update(sum(v[i]<<(2*j) for i,j in enumerate(perm)) for perm in AUT)

if __name__=='__main__':
 stat=Counter();surv=[];examples={}
 for m in reps():
  H=[i for i,x in enumerate(m) if x>=2]
  best=max(packing(m,S) for k in range(1,len(H)+1) for S in combinations(H,k))
  typ=tuple(m.count(i) for i in range(4))
  if typ==(0,11,1,0):reason='one high scalar'
  elif best>=18:reason='quotient packing'
  else:reason='survives';surv.append(m)
  stat[(typ,reason)]+=1;examples.setdefault(reason,(m,best))
 print('orbit stats')
 for (typ,reason),num in sorted(stat.items()):print(typ,reason,num)
 print('total',sum(stat.values()),'survivors',len(surv),'examples',examples)
 assert sum(stat.values())==431 and len(surv)==382
 assert sum(v for (typ,reason),v in stat.items() if reason=='quotient packing')==48
