import itertools
from collections import Counter
P=17
forms=[]
for first in range(4):
 for tail in itertools.product(range(P), repeat=3-first):
  a=(0,)*first+(1,)+tail
  if sum(x!=0 for x in a)>=3:forms.append(a)
print('forms',len(forms))
counts=[0]*65536
eligible=[[] for _ in range(65536)]
for a in forms:
 fs=[0]*17
 for v in range(16):fs[sum(a[i] for i in range(4) if v>>i&1)%17]|=1<<v
 fs=[s for s in fs if s]
 for i in range(len(fs)):
  for j in range(i+1,len(fs)):
   m=fs[i]|fs[j]
   if m.bit_count()<9:continue
   s=m
   while s:
    if s.bit_count()>=9:
     # possible subset in one fiber? max one fiber<=8, hence no duplicates for >=9
     counts[s]+=1;eligible[s].append(a)
    s=(s-1)&m
for n in range(9,17):
 c=Counter(counts[m] for m in range(65536) if m.bit_count()==n)
 print(n, sorted(c.items()),'max',max(c))
 assert max(c)<=2
