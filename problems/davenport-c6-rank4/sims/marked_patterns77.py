# One exceptional position, three high types each containing five majority copies.
# Retain exactly the prior pure-block packing condition; mark only an active
# m=1 or m=3 type, so the pure high type set is unchanged.
from quotient_fiber31 import reps, packing
from itertools import permutations, product, combinations
from collections import Counter
G=list(range(4,16))
AUT=[]
for A in permutations([1,2,3]):
 for B in permutations([1,2,3]):
  for s,t in product(range(4),repeat=2):
   shifts=[0,s,t,s^t]; low=[0,*B];high=[0,*A]
   AUT.append(tuple(((high[g>>2]<<2)|(low[g&3]^shifts[g>>2]))-4 for g in G))
assert len(set(AUT))==576
stats=Counter();out={}
for m in reps():
 H=[i for i,x in enumerate(m) if x>=2]
 if len(H)!=3:continue
 profile=tuple(sorted((m[i] for i in H),reverse=True))
 if max(packing(m,S) for k in range(1,4) for S in combinations(H,k))>=18:continue
 stabilizer=[p for p in AUT if all(m[i]==m[p[i]] for i in range(12))]
 marks={i for i,x in enumerate(m) if x in (1,3)}
 while marks:
  g=min(marks);marks.difference_update(p[g] for p in stabilizer)
  stats[(profile,m[g])]+=1
  out.setdefault(profile,[]).append(''.join(map(str,m))+' '+str(g+4))
print(stats)
for p,rows in out.items():
 name='marked_'+''.join(map(str,p))+'.txt';open(name,'w').write('\n'.join(rows)+'\n');print(name,len(rows))
