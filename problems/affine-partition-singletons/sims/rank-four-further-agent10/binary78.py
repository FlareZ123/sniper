import itertools
from collections import Counter
P=17
counts=[0]*65536
for first in range(4):
 for tail in itertools.product(range(P), repeat=3-first):
  a=(0,)*first+(1,)+tail
  if sum(x!=0 for x in a)<3:continue
  fs=[0]*17
  for v in range(16):fs[sum(a[i] for i in range(4) if v>>i&1)%17]|=1<<v
  fs=[s for s in fs if s];assert max(s.bit_count() for s in fs)<=6
  for i in range(len(fs)):
   for j in range(i+1,len(fs)):
    m=fs[i]|fs[j]
    if m.bit_count()<7:continue
    s=m
    while s:
     if s.bit_count()>=7:counts[s]+=1
     s=(s-1)&m
cubes={sum(1<<v for v in range(16) if (((v>>i)^(v>>j))&1)==b) for i in range(4) for j in range(i+1,4) for b in range(2)}
for n in [7,8]:
 exceptional={m for m in range(65536) if m.bit_count()==n and counts[m]> (5 if n==7 else 4)}
 expected={m for c in cubes for m in ([c] if n==8 else [c^(1<<v) for v in range(16) if c>>v&1])}
 assert exceptional==expected
 print(n, sorted(Counter(counts[m] for m in range(65536) if m.bit_count()==n).items()),'exceptions',len(exceptional))
