#!/usr/bin/env python3
"""Exact characteristic-uniform support elimination for a double-root binary cubic.
Rational support propagation records all nonunit prime pivots; every exceptional
characteristic is replayed exactly. No enumeration of field-valued labels.
"""
from itertools import combinations, permutations, product
from fractions import Fraction as Q
N=12
words=[sum(1<<j for j,t in enumerate(range(4,16)) if (w&t).bit_count()%2) for w in range(16)]
classes={}
for t in combinations(range(12),3):
 mask=sum(1<<j for j in t);classes.setdefault(min(mask^w for w in words),[]).append(t)
classes=list(classes.values());assert len(classes)==116
perms=[]
for rp in permutations(range(3)):
 for mp in permutations((1,2,3)):
  low=(0,)+mp
  for u,v in product(range(4),repeat=2):
   off=(u,v,u^v)
   perms.append(tuple(4*rp[i//4]+(low[i%4]^off[i//4]) for i in range(12)))
assert len(set(perms))==576
sets=set(s for s in range(1<<12) if s.bit_count()>=3)
reps=[]
while sets:
 s=min(sets);orbit={sum(1<<p[i] for i in range(N) if s>>i&1) for p in perms}
 assert orbit<=sets
 sets-=orbit;reps.append(s)
assert len(reps)==47

exceptional=set()
def factors(n):
 n=abs(n);i=2
 while i*i<=n:
  if n%i==0:
   yield i
   while n%i==0:n//=i
  i+=1
 if n>1:yield n
class Space:
 def __init__(self,n):self.n=n;self.rows={}
 def rem(self,r):
  r=list(map(Q,r))
  for i,q in sorted(self.rows.items()):
   if r[i]:r=[x-r[i]*y for x,y in zip(r,q)]
  for x in r:exceptional.update(p for p in factors(x.denominator) if p>=5)
  return r
 def has(self,r):return not any(self.rem(r))
 def add(self,r):
  r=self.rem(r);i=next((i for i,x in enumerate(r) if x),None)
  if i is None:return False
  exceptional.update(p for p in factors(r[i].numerator) if p>=5)
  self.rows[i]=[x/r[i] for x in r];return True

def closure(s,SpaceType=Space):
 S=[i for i in range(N) if s>>i&1];U=set(range(N))-set(S);n=len(S);space=SpaceType(n)
 eq=[]
 for cls in classes:
  terms=[]
  for t in cls:
   m=[i for i in t if i not in S]
   if len(m)==1:terms.append(('b',m[0]))
   elif not m:terms.append(('r',tuple(int(i in t) for i in S)))
  if terms:eq.append(terms)
 while True:
  changes=False
  for terms in eq:
   active=[(k,v) for k,v in terms if (v in U if k=='b' else not space.has(v))]
   if len(active)==1:
    k,v=active[0]
    if k=='b':U.remove(v);changes=True
    else:changes|=space.add(v)
  if not changes:break
 active=[(k,v) for terms in eq for k,v in terms if (v in U if k=='b' else not space.has(v))]
 if not active:return None
 return S,U,space

def verify(SpaceType):
 res=[d for s in reps if (d:=closure(s,SpaceType)) is not None]
 print('47 support orbits: 41 vanish individually, six residuals')
 expected=[([0,1,4,5],{10,11}),([1,2,4,8],{7,11}),([2,3,4,5,8],{9}),([2,3,4,5,8,9],set()),([0,2,3,4,5,8,9],set()),([1,2,3,4,5,6,8,9,10],set())]
 assert [(S,U) for S,U,sp in res]==expected
 for S,U,sp in res[:2]:assert len(sp.rows)==len(S)
 # The 5/6 support patterns have all nonzero labels in one six-word,
 # and each triple in that word has only its complement as another
 # representative supported there.
 for S,U,sp in res[2:4]:
  T=set(S)|U;mask=sum(1<<i for i in T);assert len(T)==6 and mask in words
  assert all(len([t for t in cl if set(t)<=T]) in (0,2) for cl in classes)
 # Seven off-support pattern: the six positions in T have equal ratios,
 # and no nonzero singular coordinate remains.
 S,U,sp=res[4];T=S[1:]
 for i in range(1,len(S)):
  r=[0]*len(S);r[1]+=1;r[i]-=1;assert sp.has(r)
 # Nine pattern: the three ratio groups, and their sum zero.
 S,U,sp=res[5];groups=[{2,5,9},{1,6,10},{3,4,8}]
 for G in groups:
  i=min(G)
  for j in G:
   r=[0]*len(S);r[S.index(i)]+=1;r[S.index(j)]-=1;assert sp.has(r)
 r=[int(i in {min(G) for G in groups}) for i in S];assert sp.has(r)
 # Among triples supported on the nine positions, every two-group mixed
 # triple is paired with its complementary triple within those two groups;
 # pure triples form exactly one class; remaining triples have one in each.
 for cl in classes:
  ts=[set(t) for t in cl if set(t)<=set(S)]
  for t in ts:
   c=[len(t&G) for G in groups]
   if max(c)==2:
    U2=set.union(*(G for G,n in zip(groups,c) if n))
    assert len(ts)==2 and U2-t in ts
   elif max(c)==3:assert set(map(frozenset,ts))==set(map(frozenset,groups))
   else:assert c==[1,1,1] and all([len(t2&G) for G in groups]==[1,1,1] for t2 in ts)

verify(Space)
print('exceptional primes',sorted(exceptional))
assert exceptional=={5}
class ModSpace:
 def __init__(self,n):self.n=n;self.rows={}
 def rem(self,r):
  r=[x%5 for x in r]
  for i,q in sorted(self.rows.items()):
   if r[i]:r=[(x-r[i]*y)%5 for x,y in zip(r,q)]
  return r
 def has(self,r):return not any(self.rem(r))
 def add(self,r):
  r=self.rem(r);i=next((i for i,x in enumerate(r) if x),None)
  if i is None:return False
  v=pow(r[i],-1,5);self.rows[i]=[x*v%5 for x in r];return True
verify(ModSpace)
print('PASS: identical six residuals in characteristic five; uniform support closure')
