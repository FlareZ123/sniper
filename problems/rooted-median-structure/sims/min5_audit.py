#!/usr/bin/env python3
"""Independent incidence-type enumeration, no geometric elimination."""
from itertools import combinations,permutations
N=5;full=(1<<N)-1;types=[t for t in range(1,full) if t.bit_count()<=N-2]
# Degree-one types never cause a pair cover, and degree-two types only
# conflict with complementary degree-three types. Enumerate triples first.
tr=[t for t in types if t.bit_count()==3];du=[t for t in types if t.bit_count()==2];si=[t for t in types if t.bit_count()==1]
tri=[sum(1<<i for i in I) for I in combinations(range(N),3)]
counts=[0,0,0];canonical=set()
perms=list(permutations(range(N)))
for n in range(11):
 for T in combinations(tr,n):
  if any(a|b==full for a,b in combinations(T,2)):continue
  avail=si+[x for x in du if all(x|t!=full for t in T)]
  for mask in range(1<<len(avail)):
   P=T+tuple(x for j,x in enumerate(avail) if mask>>j&1);counts[0]+=1
   M=[frozenset(x for x in P if x>>i&1) for i in range(N)]
   if any(M[i]<=M[j] for i in range(N) for j in range(N) if i!=j):continue
   counts[1]+=1
   if any(all(any(x&I==1<<i for x in P) for i in range(N) if I>>i&1) and not any(all(x&I for x in M[j]) for j in range(N) if not I>>j&1) for I in tri):continue
   counts[2]+=1
   canonical.add(min(sum(1<<types.index(sum(1<<p[i] for i in range(N) if x>>i&1)) for x in P) for p in perms))
print('counts',counts,'canonical',len(canonical));print('patterns',sorted(canonical))
