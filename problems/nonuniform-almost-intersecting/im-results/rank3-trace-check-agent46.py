#!/usr/bin/env python3
"""Exhaustive monotone self-dual rank <=3 profiles. Python standard library only.
Masks use low bits for the ground set. See manuscript for branching completeness.
"""
from itertools import combinations, product, permutations
from collections import Counter
from functools import lru_cache

def mask(xs):return sum(1<<i for i in xs)
@lru_cache(None)
def triples(n):return tuple(mask(c) for c in combinations(range(n),3))
@lru_cache(None)
def pairs(n):return tuple(mask(c) for c in combinations(range(n),2))

def seeds():
 seen=set()
 # Edge 012, then edges meeting it at exactly 0,1,2. Relabel outside
 # coordinates by first appearance; 6 slots suffice for the three pairs.
 for a,b,c in product(combinations(range(6),2),repeat=3):
  if not (set(a)&set(b) and set(a)&set(c) and set(b)&set(c)):continue
  lab={};e=[7]
  for i,s in enumerate((a,b,c)):
   for j in s:
    if j not in lab:lab[j]=3+len(lab)
   e.append((1<<i)|mask(lab[j] for j in s))
  seen.add(tuple(sorted(e)))
 return seen

seen=set();leaves=set();phase1=0;phase2=0

def search(es):
 global phase1,phase2
 if es in seen:return
 seen.add(es);n=max(es).bit_length();full=(1<<n)-1
 tt=[p for p in pairs(n) if all(p&e for e in es)]
 if tt:
  phase1+=1
  # Completion must kill each 2-transversal. At most one new point,
  # since the existing seed has no common point.
  cand=[x for x in triples(n+1) if all(x&e for e in es) and x not in es]
  choices=min(([x for x in cand if not p&x] for p in tt),key=len)
 else:
  phase2+=1
  # No 2-transversal implies no new point can occur in an extension.
  cand=[x for x in triples(n) if all(x&e for e in es) and x not in es]
  # Every still-bichromatic assignment needs a monochromatic new edge.
  choices=None
  for x in range(1<<(n-1)):
   y=full^x
   if any(e&x==e or e&y==e for e in es):continue
   cs=[e for e in cand if e&x==e or e&y==e]
   if choices is None or len(cs)<len(choices):choices=cs
   if not choices:break
  if choices is None:
   leaves.add(es);return
 for x in choices:search(tuple(sorted(es+(x,))))

def profile(n,selected):
 return tuple(sum(x.bit_count()==i and selected(x) for x in range(1<<n)) for i in range(n+1))

def fano_isomorphic(es):
 # The projective lines are triples a,b,a xor b on the seven nonzero
 # vectors of F_2^3, labeled 0,...,6 for vector values 1,...,7.
 fano={mask((a-1,b-1,(a^b)-1)) for a,b in combinations(range(1,8),2)}
 return any({mask(p[j] for j in range(7) if e>>j&1) for e in fano}==set(es)
            for p in permutations(range(7)))

if __name__=='__main__':
 ss=seeds();assert len(ss)==11
 for s in sorted(ss):search(s)
 assert (len(seen),phase1,phase2,len(leaves))==(872,146,726,138)
 counts=Counter()
 for es in leaves:
  n=max(es).bit_length();assert n<=7
  f=lambda x:not any(e&x==e for e in es)
  assert all(f(x)!=f(((1<<n)-1)^x) for x in range(1<<n))
  p=profile(7,f);counts[p]+=1
  if p==(1,7,21,28,7,0,0,0):assert fano_isomorphic(es)
 assert counts==Counter({(1,7,21,25,10,0,0,0):136,(1,7,21,28,7,0,0,0):2})
 print('PASS: 11 seeds, 872 states (146/726), 138 terminal systems:')
 for p,c in sorted(counts.items()):print(c,p)
 # If a two-element minimal edge exists, the mixed fiber H has rank
 # and dual rank <=2. The nine possibilities (up to coordinate labels
 # and dummy bits) follow from the elementary graph classification.
 cases=[(1,[1]),(2,[1,2]),(2,[3]),(3,[1,6]),(4,[3,12]),
        (3,[3,6]),(4,[3,6,12]),(3,[3,5,6]),(4,[3,6,12,9])]
 counts=Counter()
 for n,es in cases:
  H=lambda y:any(y&e==e for e in es)
  def selected(x):
   ab=x&3;y=(x>>2)&((1<<n)-1)
   return not (ab==3 or (ab==1 and H(y)) or (ab==2 and not H(((1<<n)-1)^y)))
  counts[profile(7,selected)]+=1
 assert counts==Counter({(1,7,18,22,13,3,0,0):3,(1,7,19,23,12,2,0,0):2,
                        (1,7,20,24,11,1,0,0):4})
 assert profile(7,lambda x:not x&1)==(1,6,15,20,15,6,1,0)
 print('PASS: nine mixed fibers and dictator; all profiles dominated by Fano.')
