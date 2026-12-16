#!/usr/bin/env python3
"""Exact 4/12 high-kernel shape CSP; builds companion C++17 generator."""
from itertools import combinations
from collections import Counter,defaultdict
from functools import lru_cache
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
A=[102,156,250,375,397,491];B=[115,142,253,354,415,492]
def ev(a,x):
 return ((a&7) if x&1 else 0)^((a>>3&7) if x&2 else 0)^((a>>6&7) if x&4 else 0)
pair_labels=defaultdict(list)
for i,a in enumerate(A):
 for j,b in enumerate(B,6):
  for x in range(1,8):
   if ev(a,x)==ev(b,x):pair_labels[i,j].append(x-1)
assert sum(map(len,pair_labels.values()))==42
def mul(a,b):return sum(ev(a,b>>(3*j)&7)<<(3*j) for j in range(3))
assert mul(161,161)==273 and {mul(161,mul(a,161)) for a in A}==set(B)
def span(b):
 s=[0]
 for x in b:s += [v^x for v in s]
 return frozenset(s)
def pattern(rel,m):
 q={a:0 for a in rel};dim=0
 for j in range(m):
  x=1<<j
  if x not in q:
   q.update({a^x:v^(1<<dim) for a,v in list(q.items())});dim+=1
 return [q[1<<j] for j in range(m)]
def patterns():
 E=[x for x in range(1,128) if x.bit_count()%2==0 and x.bit_count()>2]
 for r in (4,5):
  rels={span(b) for b in combinations(E,7-r) if len(span(b))==1<<(7-r)}
  for R in sorted(rels,key=lambda R:tuple(sorted(R))):
   if any(x.bit_count()==2 for x in R):continue
   yield (7,r,pattern(R,7))
 lines=sorted({frozenset((i-1,j-1,(i^j)-1)) for i,j in combinations(range(1,8),2)},key=lambda s:tuple(sorted(s)))
 for L in lines:
  cls=[];seen=[]
  for j in range(7):
   a=L if j in L else frozenset((j,))
   if a not in seen:seen.append(a)
   cls.append(seen.index(a))
  for R in [frozenset((0,))]+[frozenset((0,x)) for x in range(32) if x.bit_count()==4]:
   p=pattern(R,5)
   yield (5,5-(len(R)==2),[p[c] for c in cls])
with TemporaryDirectory() as tmp:
 exe=str(Path(tmp)/'shape-census')
 subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('binary-seven-s5-twelve-shapes-agent38.cpp')),'-o',exe],check=True)
 lines=iter(subprocess.check_output([exe],text=True).splitlines())
 H=[tuple(map(int,next(lines).split())) for _ in range(int(next(lines)))]
 L=[tuple(map(int,next(lines).split())) for _ in range(int(next(lines)))]
 assert next(lines,None) is None
# shape tuple = (mask,disjoint-shift mask,period mask,sum,affine dimension,31 signatures)
P=list(patterns())
assert Counter((a,b) for a,b,c in P)=={(7,5):175,(5,4):35,(7,4):30,(5,5):7}
@lru_cache(None)
def domains(key):
 S=sum(1<<t for t in key);hd=defaultdict(list);ld=defaultdict(list)
 for x in H:
  if x[1]&S==S:hd[x[3]].append(x)
 for x in L:
  if x[1]&S==S:ld[x[3]].append(x)
 return hd,ld
def solve(T,H,L):
 S=[H]*6+[L]*6;dom=[(1<<len(x))-1 for x in S];links=[[] for _ in range(12)]
 for (i,j),ls in pair_labels.items():
  t=tuple(sorted({T[x] for x in ls}));a=defaultdict(int);b=defaultdict(int)
  for k,s in enumerate(S[i]):a[tuple(s[4+x] for x in t)]|=1<<k
  for k,s in enumerate(S[j]):b[tuple(s[4+x] for x in t)]|=1<<k
  links[i].append((j,tuple((v,b.get(k,0)) for k,v in a.items())))
  links[j].append((i,tuple((v,a.get(k,0)) for k,v in b.items())))
 def propagate(D,Q):
  while Q:
   i=Q.pop();di=D[i]
   if not di:return False
   for j,conn in links[i]:
    z=0
    for a,b in conn:
     if a&di:z|=b
    dj=D[j]&z
    if dj!=D[j]:
     if not dj:return False
     D[j]=dj;Q.append(j)
  return True
 def recur(D):
  i=min((i for i in range(12) if D[i].bit_count()>1),key=lambda i:D[i].bit_count(),default=-1)
  if i<0:
   sol=[S[i][d.bit_length()-1] for i,d in enumerate(D)]
   assert all(sol[i][4+T[x]]==sol[j][4+T[x]] for (i,j),ls in pair_labels.items() for x in ls)
   yield sol;return
  a=D[i]
  while a:
   b=a&-a;a-=b;d=D.copy();d[i]=b
   if propagate(d,[i]):yield from recur(d)
 if propagate(dom,list(range(12))):yield from recur(dom)
@lru_cache(None)
def affspan(m):
 pts=[i for i in range(32) if m>>i&1];B={0}
 for x in pts:B|={b^x^pts[0] for b in B}
 return frozenset(B)
stats=defaultdict(Counter)
for n,r,T in P:
 hd,ld=domains(frozenset(T))
 # Common type sum follows from high-bin graph lemma in
 # binary-seven-s5-fourteen-agent38.py (valid also for 4/12).
 for v in set(hd)&set(ld):
  for sol in solve(T,hd[v],ld[v]):
   p=(1<<32)-2
   for s in sol:p&=s[2]
   if p.bit_count()>=3:
    stats[n,r]['period>=2']+=1;continue
   if all(s[4]==4 for s in sol[:6]):
    ds={affspan(s[0]) for s in sol[:6]}; common=next(iter(ds))
    if len(ds)==1 and all(affspan(s[0])<=common for s in sol[6:]) and v:
     stats[n,r]['tetra common hull']+=1;continue
   stats[n,r]['remaining']+=1
expected={
 (5,4):{'period>=2':17640,'tetra common hull':7350,'remaining':35163},
 (5,5):{'period>=2':245,'tetra common hull':735},
 (7,4):{'period>=2':15120,'tetra common hull':6300,'remaining':14748},
 (7,5):{'period>=2':6125,'tetra common hull':18375},
}
assert stats==expected,(stats,expected)
for k in sorted(stats):print(k,dict(stats[k]))
print('PASS: all rank-five nonconstant high-kernel patterns excluded by two analytic obstructions')
