from itertools import combinations, permutations, product
from collections import Counter
import sys
def mask(xs):return sum(1<<x for x in xs)
def bits(m):return [i for i in range(9) if m>>i&1]
def match(xs):
 if not xs:yield ();return
 a=xs[0]
 for b in xs[1:]:
  for rest in match([x for x in xs if x!=a and x!=b]):yield (mask([a,b]),)+rest
H=range(6);Z=range(6,9)
M=list(match(list(H)));assert len(M)==15
hp=[mask(t) for t in combinations(H,2)]
root={3,12,48}
target={t:3 if t in root else 1 for t in hp}
trip=[mask(t) for t in combinations(H,3)]
opts=[]
for T in combinations(trip,4):
 c=Counter(p for t in T for p in hp if t&p==p)
 if all(c[p]<=target[p] for p in hp):opts.append((T,c))
R=set()
for ms in product(M,repeat=3):
 c=Counter(p for m in ms for p in m)
 if any(c[p]>target[p] for p in hp):continue
 for T,ct in opts:
  if all(c[p]+ct[p]==target[p] for p in hp):
   R.add(tuple(sorted(list(T)+[p|(1<<z) for z,m in zip(Z,ms) for p in m])))
assert len(R)==104,len(R)
ps=[]
for p in permutations(range(3)):
 for f in product(range(2),repeat=3):
  for z in permutations(Z):
   v=[2*p[i//2]+(i%2^f[i//2]) for i in H]+list(z)
   ps.append(v)
assert len(ps)==288
def image(r,p):return tuple(sorted(mask(p[i] for i in bits(t)) for t in r))
rr=sorted({min(image(r,p) for p in ps) for r in R})
assert len(rr)==4,rr
for r in rr:print('R:',*r)
