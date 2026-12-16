"""Exact three-pole closure over all factor_poles53 output files.
Coefficient index is number of path vertices = path edges +1.
Counts are in the saturated nonnegative-integer semiring (0,1,2+).
"""
from pathlib import Path
from itertools import permutations, product, combinations_with_replacement
from functools import lru_cache
import sys
@lru_cache(maxsize=200000)
def mul(a,b):
 p=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:p[i+j]=min(2,p[i+j]+x*y)
 while len(p)>1 and not p[-1]:p.pop()
 return tuple(p)
@lru_cache(maxsize=200000)
def add(a,b):return tuple(min(2,(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)) for i in range(max(len(a),len(b))))
@lru_cache(maxsize=200000)
def power(p):return min(2,sum(x for i,x in enumerate(p) if i>=4 and i&(i-1)==0))
@lru_cache(maxsize=200000)
def pair_power(a,b):return power(mul(a,b))
@lru_cache(maxsize=None)
def orientations(sig):return tuple(sorted(set(permutations(sig))))
def compose(A,B,C):
 q=A[0]+B[0]+C[0]
 if q>1:return
 for a,b,c in product(orientations(A[1]),orientations(B[1]),orientations(C[1])):
  loop=power(mul(mul(a[0],b[0]),c[0]))
  if q+loop>1:continue
  ab=add(mul(a[1],b[2]),mul(mul(a[2],c[0]),b[1]))
  bc=add(mul(b[1],c[2]),mul(mul(b[2],a[0]),c[1]))
  ca=add(mul(c[1],a[2]),mul(mul(c[2],b[0]),a[1]))
  yield(q+loop,tuple(sorted((ab,bc,ca))))
V=(0,1);triv=(0,(V,V,V));states={triv}
exact={2:set(),3:set()}
for f in Path(sys.argv[1]).glob('*.txt'):
 for line in f.read_text().splitlines():
  a=line.split()
  k,q=int(a[0]),int(a[1])
  ps=tuple(tuple(int(x) for x in s.rstrip(',').split(',')) for s in a[7 if k==2 else 8:])
  assert len(ps)==(1 if k==2 else 3)
  exact[k].add((q,ps))
  if k==3:states.add((q,tuple(sorted(tuple(min(2,x) for x in p) for p in ps))))
print('exact two-pole spectra',len(exact[2]),'power-free',sum(s[0]==0 for s in exact[2]))
print('exact three-pole spectra',len(exact[3]),'power-free',sum(s[0]==0 for s in exact[3]))
print('seed states',len(states),'power-free',sum(s[0]==0 for s in states),flush=True)
old=set(); tested=set();iteration=0
while old!=states:
 iteration+=1;old=states.copy();z=sorted(s for s in old if s[0]==0);o=sorted(s for s in old if s[0]==1)
 for A,B in combinations_with_replacement(z,2):
  for C in z+o:
   key=tuple(sorted((A,B,C)))
   if key in tested:continue
   tested.add(key);states.update(compose(*key))
 print('round',iteration,'states',len(states),'power-free',sum(s[0]==0 for s in states),'triples',len(tested),flush=True)
checks=0
for A in sorted(states):
 for B in sorted(states):
  if A[0]+B[0]>1 or A==B==triv:continue
  for b in orientations(B[1]):
   checks+=1;q=A[0]+B[0]+sum(pair_power(a,c) for a,c in zip(A[1],b))
   if q<=1:raise RuntimeError(('found',A,B,b,q))
print('all closures excluded:',checks,'ordered oriented pairs')
