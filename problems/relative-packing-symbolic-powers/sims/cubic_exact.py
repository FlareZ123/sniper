#!/usr/bin/env python3
"""Solver-free exhaustive exclusion of rank <=3 3-packed cube gaps.
Search only five-witness profiles permitted by the analytic size bound.
Repair branching enumerates every possible completion by extra minimal edges.
No external libraries. See proof for the finite reduction.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter

M=5
AIDX=(0,1); XIDX=(2,3,4)
MASKS=tuple(s for s in range(1,32) if (s&3).bit_count()<=1 and (
 (s.bit_count()<=2 and (s&28).bit_count()<=1) or
 (s.bit_count()>=3 and (s&3).bit_count()==1 and (s&28).bit_count()>=2)))
assert len(MASKS)==19
TRIPLES=tuple(combinations_with_replacement(range(5),3));ALLTR=(1<<len(TRIPLES))-1
BAD={s:sum(1<<j for j,T in enumerate(TRIPLES) if sum((s>>i)&1 for i in T)>(s.bit_count()+1)//2) for s in MASKS}
PERMS=tuple(tuple(p)+tuple(q) for p in permutations(AIDX) for q in permutations(XIDX))
MAPS=tuple({s:sum(1<<p[i] for i in range(5) if s>>i&1) for s in MASKS} for p in PERMS)

def bits(m):
 while m:
  b=m&-m;yield b;m-=b

def subs(m):
 s=m
 while True:
  yield s
  if not s:break
  s=(s-1)&m

def antichain(es):
 return all(e and f&e!=e for i,e in enumerate(es) for j,f in enumerate(es) if i!=j)

def feasible(e,f,g,S,D):
 return ((e&f)|(f&g)|(g&e))&S==0 and e&f&g&D==0

def no_three(es,S,D):
 return not any(feasible(e,f,g,S,D) for e,f,g in combinations_with_replacement(es,3))

def is_cover(es,B):return all(e&B for e in es)

def minimal_cap(es,S,D):
 V=S|D
 if any(is_cover(es,b) for b in bits(V)):return False
 if any(is_cover(es,b|c) for b,c in combinations(bits(S),2)):return False
 cv=[b|c for b in bits(D) for c in bits(S) if is_cover(es,b|c)]
 cv += [b|c|f for b,c,f in combinations(bits(S),3) if is_cover(es,b|c|f)]
 union=0
 for c in cv:union|=c
 return union==V

def residual_cover(es,S,D):
 V=S|D
 for e in es:
  z=e&S;ones=(S^z)|(e&D)
  if not is_cover(es,z) and not any(is_cover(es,z|b) for b in bits(ones)):return False
 return True

def projections(es,R,C,V):
 dele=V^R^C
 return [e&R for e in es if not e&dele]

def disjoint_packs(es,t,R,C,V):
 """All t-element tuples of original edge masks that project disjointly.
 If an edge projects to empty, t repeats of it suffice (unit minor).
 Other repairs must still be enumerated.
 """
 dele=V^R^C
 avail=[(e,e&R) for e in es if not e&dele]
 for e,p in avail:
  if not p:yield (e,)*t
 for group in combinations(avail,t):
  used=0
  for e,p in group:
   if used&p:break
   used|=p
  else:yield tuple(e for e,p in group)

def violations(es,V):
 for R in sorted(range(V+1),key=int.bit_count):
  if R.bit_count()<2:continue
  for C in subs(V^R):
   ps=projections(es,R,C,V)
   if not ps or 0 in ps:continue
   common=R
   for p in ps:common&=p
   if common:continue
   if not any(not p&q for p,q in combinations(ps,2)):
    yield (2,R,C);continue
   if R.bit_count()<3:continue
   if any(not (p&q or p&r or q&r) for p,q,r in combinations(ps,3)):continue
   if any(is_cover(ps,b|c) for b,c in combinations(bits(R),2)):continue
   yield (3,R,C)

def canonical(rows):
 return rows==min(tuple(sorted(mp[s] for s in rows)) for mp in MAPS)

def witnesses():
 counts=Counter()
 def visit(rows,last,degs,d,ss0,ss1,bad):
  n=len(rows)
  if n>=1:counts['prefixes']+=1
  if n>=5 and 1<=d<=2 and ss0>=2 and ss1>=2 and bad==ALLTR:
   counts['failed_round']+=1
   if canonical(rows):
    counts['canonical']+=1
    S=sum(1<<i for i,s in enumerate(rows) if s.bit_count()<=2);D=((1<<n)-1)^S
    es=tuple(sum(1<<j for j,s in enumerate(rows) if s>>i&1) for i in range(5))
    if antichain(es) and minimal_cap(es,S,D) and residual_cover(es,S,D):
     counts['necessary']+=1
     yield tuple(rows),tuple(sorted(es)),S,D
  if n==7:return
  for j in range(last,len(MASKS)):
   s=MASKS[j];d1=d+(s.bit_count()>=3)
   if d1>2:continue
   nd=tuple(degs[i]+((s>>i)&1) for i in range(5))
   if max(nd)>3:continue
   u=ss0+int(s.bit_count()<=2 and bool(s&1));v=ss1+int(s.bit_count()<=2 and bool(s&2))
   if u+3-nd[0]<2 or v+3-nd[1]<2:continue
   yield from visit(rows+(s,),j,nd,d1,u,v,bad|BAD[s])
 yield from visit((),0,(0,)*5,0,0,0,0)
 print('profile counts',dict(counts),flush=True)

def complete(es,S,D,stats):
 V=S|D
 universe=tuple(e for e in range(1,V+1) if e.bit_count()<=3 and e not in es
  and antichain(es+(e,)) and no_three(es+(e,),S,D))
 stats['initial_extra_max']=max(stats['initial_extra_max'],len(universe))
 seen=set()
 def dfs(current,available):
  current=tuple(sorted(current));available=tuple(e for e in available if e not in current)
  if current in seen:return
  seen.add(current);stats['nodes']+=1
  if not minimal_cap(current,S,D) or not residual_cover(current,S,D):stats['cover_prune']+=1;return
  available=tuple(e for e in available if antichain(current+(e,)) and no_three(current+(e,),S,D))
  best=None
  for t,R,C in violations(current,V):
   stats['minor_tests']+=1
   repairs=set()
   for pack in disjoint_packs(current+available,t,R,C,V):
    new=tuple(sorted(set(pack)-set(current)))
    assert new
    nxt=current+new
    if antichain(nxt) and no_three(nxt,S,D):repairs.add(new)
   minimal=[]
   for r in sorted(repairs,key=lambda r:(len(r),r)):
    if not any(set(a)<=set(r) for a in minimal):minimal.append(r)
   if not minimal:stats['unrepairable']+=1;return
   if best is None or len(minimal)<len(best):best=minimal
   if len(best)==1:break
  if best is None:
   raise RuntimeError(('COUNTEREXAMPLE',current,S,D))
  for new in best:dfs(current+new,available)
 dfs(es,universe)

if __name__=='__main__':
 stats=Counter();profiles=[]
 for rows,es,S,D in witnesses():
  stats['profiles']+=1;profiles.append((rows,es,S,D))
  complete(es,S,D,stats)
 print('completion counts',dict(stats))
 print('witness profiles',profiles)
