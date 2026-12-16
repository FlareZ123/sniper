#!/usr/bin/env python3
"""Characteristic-free support and integer-lattice certificate.
Every arithmetic operation concerns binary masks or integer exponents.
"""
from itertools import combinations, permutations, product
from collections import defaultdict, Counter
N=12
words=[sum(1<<j for j,t in enumerate(range(4,16)) if (w&t).bit_count()%2) for w in range(16)]
triples=list(combinations(range(N),3));masks=[sum(1<<j for j in t) for t in triples]
classes={}
for t in masks:classes.setdefault(min(t^w for w in words),[]).append(t)
classes=list(classes.values());assert len(classes)==116
# At most three representatives, all pairwise disjoint.
assert max(map(len,classes))==3
assert all(not(t&u) for cl in classes for t,u in combinations(cl,2))
ones=[];zeros=[];active=[];groups=defaultdict(list)
for s in range(1<<N):
 cts=[sum(t&s==t for t in cl) for cl in classes]
 ones.append(sum(1<<i for i,c in enumerate(cts) if c==1))
 zeros.append(sum(1<<i for i,c in enumerate(cts) if c==0))
 active.append(sum(1<<i for i,t in enumerate(masks) if t&s==t))
 if s.bit_count()>=3:
  # singleton class support must agree in the two coordinates.
  key=tuple(i for i,cl in enumerate(classes) if len(cl)==1 and cts[i])
  groups[key].append(s)
clmask=[sum(1<<masks.index(t) for t in cl) for cl in classes if len(cl)>1]
candidates=set()
for g in groups.values():
 for i,a in enumerate(g):
  for b in g[i:]:
   if (ones[a]&zeros[b]) or (zeros[a]&ones[b]):continue
   # Need at least two active DISTINCT triples in some class.
   if not any(((active[a]|active[b])&m).bit_count()>1 for m in clmask):continue
   candidates.add((a,b))
assert len(candidates)==1457
permmaps=[]
for rp in permutations(range(3)):
 for mp in permutations((1,2,3)):
  low=(0,)+mp
  for u,v in product(range(4),repeat=2):
   off=(u,v,u^v);p=tuple(4*rp[i//4]+(low[i%4]^off[i//4]) for i in range(N))
   mp0=[0]*(1<<N)
   for s in range(1,1<<N):
    z=s&-s;mp0[s]=mp0[s^z]|(1<<p[z.bit_length()-1])
   permmaps.append(mp0)
assert len(permmaps)==576
reps=[]
while candidates:
 a,b=min(candidates);orbit={tuple(sorted((m[a],m[b]))) for m in permmaps}
 assert orbit<=candidates
 candidates-=orbit;reps.append((a,b))
assert len(reps)==23
small=[(a,b) for a,b in reps if (a|b).bit_count()==6]
assert len(small)==10 and all(a|b in words for a,b in small)
assert all((a|b).bit_count()>=6 for a,b in reps)
# Binary geometry for all unequal larger supports.
large=[(a,b) for a,b in reps if a!=b and (a|b).bit_count()>6]
assert set(large)=={(828,963),(274,3276),(828,1370)}
for a,b in large:
 assert b in words and b.bit_count()==6
 if a!=274:assert a in words and a.bit_count()==6
 else:assert a.bit_count()==3
 # For each six-word coordinate, all 10 complementary pairs occur. At
 # most one pair has another coordinate's supported triple in its class.
 for s,t in ((a,b),(b,a)):
  if s.bit_count()!=6:continue
  cl=[c for c in classes if any(x&s==x for x in c)]
  assert len(cl)==10 and all(sum(x&s==x for x in c)==2 for c in cl)
  assert sum(any(x&t==x for x in c) for c in cl)<=1

# Integer row-Hermite elimination; never divides a forced relation in
# the multiplicative group. A row is a relation rho^row=1.
def basis(rows,n):
 rows=[list(r) for r in rows];rank=0;piv=[]
 for i in range(n):
  j=next((j for j in range(rank,len(rows)) if rows[j][i]),None)
  if j is None:continue
  rows[rank],rows[j]=rows[j],rows[rank]
  for j in range(rank+1,len(rows)):
   while rows[j][i]:
    q=rows[rank][i]//rows[j][i]
    rows[rank]=[x-q*y for x,y in zip(rows[rank],rows[j])]
    rows[rank],rows[j]=rows[j],rows[rank]
  if rows[rank][i]<0:rows[rank]=[-x for x in rows[rank]]
  piv.append(i);rank+=1
 return rows[:rank],piv

def member(r,b,p):
 r=list(r)
 for row,i in zip(b,p):
  q=r[i]//row[i]
  r=[x-q*y for x,y in zip(r,row)]
 return not any(r)

def close(s):
 S=[i for i in range(N) if s>>i&1];n=len(S);rows=[]
 cls=[[tuple((t>>i)&1 for i in S) for t in c if t&s==t] for c in classes]
 while True:
  b,p=basis(rows,n);add=[]
  for c in cls:
   a=[r for r in c if not member(r,b,p)]
   if len(a)==1:add.append(a[0])
  if not add:break
  rows+=add
 act=[r for c in cls for r in c if not member(r,b,p)]
 if not act:return None
 return S,b,p
res=[]
for a,b in reps:
 if a!=b or (a|b).bit_count()<=6:continue
 if (d:=close(a)) is not None:res.append((a,d))
assert {s for s,d in res}=={4095,1918,829}
for s,(S,b,p) in res:
 if s==4095:continue # uniform high-support root classification
 if s==829:
  group={2,3,4,5,8,9}
  for j in group:
   r=[int(i==2)-int(i==j) for i in S];assert member(r,b,p)
 else:
  groups=[{2,5,9},{1,6,10},{3,4,8}]
  for G in groups:
   for j in G:
    r=[int(i==min(G))-int(i==j) for i in S];assert member(r,b,p)
  r=[int(i in {min(G) for G in groups}) for i in S];assert member(r,b,p)
  for cl in classes:
   ts=[{i for i in S if t>>i&1} for t in cl if t&s==t]
   for t in ts:
    c=[len(t&G) for G in groups]
    if max(c)==2:
     U=set.union(*(G for G,n in zip(groups,c) if n));assert len(ts)==2 and U-t in ts
    elif max(c)==3:assert set(map(frozenset,ts))==set(map(frozenset,groups))
    else:assert c==[1,1,1] and all([len(t2&G) for G in groups]==[1,1,1] for t2 in ts)
print('PASS: 1457 support pairs, 23 orbits, ten six-words; unequal residuals',large)
print('PASS: integer lattice residuals',[(s,len(S)) for s,(S,b,p) in res])
