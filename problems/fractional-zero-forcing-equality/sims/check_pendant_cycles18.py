from fractions import Fraction
from functools import lru_cache

N=12
edges=[(0,1),(1,2),(2,3),(1,4),(4,5),(5,6),(6,7),(7,1),(2,8),(8,9),(9,10),(10,11),(11,2)]
nb=[set() for _ in range(N)]
for u,v in edges:nb[u].add(v);nb[v].add(u)
Nmask=[sum(1<<j for j in a) for a in nb]
F=[m for m in range(1,1<<N) if all(m>>j&1 or (m&Nmask[j]).bit_count()!=1 for j in range(N))]
M=[m for m in F if not any((g&m)==g for g in F if g.bit_count()<m.bit_count())]
Z=min(s.bit_count() for s in range(1,1<<N) if all(s&f for f in M))
@lru_cache(None)
def pack(A):
 if not A:return 0
 b=A&-A
 return max([pack(A^b),*[1+pack(A^f) for f in M if f&b and f&A==f]])
forts=[{0,1,3,5,6},{0,2,3,9,10},{4,5,7},{4,6,7},{8,9,11},{8,10,11}]
for f in forts:assert sum(1<<i for i in f) in F
assert all(sum(i in f for f in forts)==2 for i in range(N))
assert Z==3 and pack((1<<N)-1)==2
print('PASS example: vertices',N,'minimal forts',len(M),'Z=Z*=3, ft=2')

for t in range(2,101):
 q=t-1
 I=[set(range(1,2*j,2))|set(range(2*j+2,2*q+1,2)) for j in range(q+1)]
 J=[set(range(2,2*j+1,2))|set(range(2*j+3,2*q,2)) for j in range(q)]
 for s in I:
  assert len(s)==q and all(i+1 not in s for i in s)
 for s in J:
  assert len(s)==q-1 and 1 not in s and 2*q not in s and all(i+1 not in s for i in s)
 for i in range(1,2*q+1):
  z=Fraction(sum(i in s for s in I),q+1)+Fraction(sum(i in s for s in J),q+1)
  assert z==Fraction(q,q+1),(t,i,z)
print('PASS odd-cycle exact rational identities, t=2,...,100')
