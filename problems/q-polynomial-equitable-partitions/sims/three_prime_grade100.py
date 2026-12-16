#!/usr/bin/env python3
"""Exact independent executable census for three distinct odd squarefree primes.
No actual prime sizes are bounded or enumerated. The graph-to-table bridge is
proved in three-prime-grade-cube-agent100.md. See ThreePrimeGrade100.lean
for a separate kernel reduction of the universal finite Boolean exclusion.
"""
from itertools import product
from collections import Counter, defaultdict
from functools import lru_cache
N=8
# 0 none; 1 pure0; 2 pure1; 3 full; 4 mixed
AX=(0,1,2,4)
PA=(0,1,2,3,4)
# combine spans, ignoring possible mixed-mixed independence

def join(a,b):
 if not a:return b
 if not b:return a
 if a==b:return a
 return 3

def mul(a,b):
 if a==0 or b==0:return 0
 if a==4:return b
 if b==4:return a
 return a&b

def targets(a,b):
 c=a&b; x=a^b
 return [x|d for d in range(N) if d&~c==0]
TARGETS=[[targets(a,b) for b in range(N)]for a in range(N)]
proj=lambda a: 3 if a==4 else a
rank=lambda a: 2 if a==3 else int(bool(a))

@lru_cache(None)
def advance(state,first):
 out=list(state)
 for a,u in enumerate(state):
  if not u:continue
  for b,v in enumerate(first):
   z=mul(u,v)
   if z:
    for t in TARGETS[a][b]:out[t]=join(out[t],z)
 return tuple(out)

@lru_cache(None)
def arithmetic_ok(d,grades):
 options=[]
 for b in (1,2,4):
  slab=[m for m in range(1,N) if m&b]
  edges=[m for m in range(N) if not m&b]
  ok=False
  for match in range(16):
   p=list(range(d+1))
   def union(a,b):
    a,b=p[a],p[b]
    if a!=b:
     p[:]=[a if x==b else x for x in p]
   for e,m in enumerate(edges):
    a,c=grades[m];x,y=grades[m|b]
    if match&(1<<e):x,y=y,x
    union(a,x);union(c,y)
   vals=[tuple(sorted(p[i] for i in g))for g in grades]
   if len({vals[m] for m in slab})==1:
    if any(grades[m]!=grades[n] and set(grades[m])&set(grades[n]) for m in slab for n in slab):continue
   ok=True;break
  if not ok:return False
 return True

counts=Counter(); survivors=defaultdict(set)

def rec(state,first,grade,gtable,forced2):
 counts['states']+=1
 if all(x==3 for x in state):
  d=grade-1
  if d<3:return
  counts['terminal']+=1; counts['d='+str(d)]+=1
  grades=tuple(tuple(g)for g in gtable)
  if arithmetic_ok(d,grades):
   counts['survivors']+=1
   survivors[first].add(grades)
  return
 if grade>16:raise AssertionError("fuel exhausted before a terminal or stationary state")
 low=advance(state,first)
 # actual projection spaces are exact; unknown mixed sum may be full
 opts=[]
 for m,x in enumerate(low):
  if grade==2 and m in forced2:
   t=forced2[m]
   # t must contain low (rank2 any), projection actual fixed
   if t==4 and x not in (0,4):return
   if proj(t)!=proj(x):return
   opts.append((t,))
  elif x==4:opts.append((4,3))
  else:opts.append((x,))
 for st in product(*opts):
  if st==state:continue
  ng=tuple(g+(grade,)*(rank(y)-rank(x)) for g,x,y in zip(gtable,state,st))
  rec(st,first,grade+1,ng,forced2)

for axes in product(AX,repeat=3):
 B={1<<i for i,a in enumerate(axes) if not a}
 for pairs in product(PA,repeat=3):
  first0=(4,axes[0],axes[1],pairs[0],axes[2],pairs[1],pairs[2],0)
  # each sheet spans all primes
  if any(not any(m&(1<<i) and proj(first0[m])&(1<<s) for m in range(1,N))for i in range(3)for s in range(2)):continue
  bad=False;forced2={0:3}
  for i,a in enumerate(axes):forced2[1<<i]=4 if not a else 3
  for m in (3,5,6):
   if first0[m] and any(m&b for b in B):
    if first0[m]!=4:bad=True;break
    if any(m&(1<<i) and axes[i] in (1,2)for i in range(3)):bad=True;break
    forced2[m]=3
  if bad:continue
  for sigma in (1,2):
   first=(3 if sigma==1 else 4,)+first0[1:]
   gtable=((0,1) if sigma==1 else (0,),)+tuple((1,)*rank(x)for x in first[1:])
   counts['first']+=1
   rec(first,first,2,gtable,forced2)
print(counts, 'distinct',sum(map(len,survivors.values())), 'first',len(survivors),'arith cache',arithmetic_ok.cache_info())
assert counts['first']==5166 and counts['states']==13382
assert counts['terminal']==2248 and counts['d=3']==2216 and counts['d=4']==32
assert not survivors and counts['survivors']==0
assert arithmetic_ok.cache_info().misses==596
print('PASS: every terminal d>=3 table has a prime-slab contradiction')
