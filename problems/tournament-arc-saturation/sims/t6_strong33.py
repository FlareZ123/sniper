#!/usr/bin/env python3
"""Exact sufficient certificates for strong saturation via finite lex towers.
Not a negative test: failure means only this sufficient construction failed.
"""
from itertools import combinations, permutations
from functools import lru_cache
from collections import defaultdict
from t6_certificate33 import CASES, host_arc

N=6
P={k:tuple(combinations(range(k),2)) for k in range(1,N+1)}
IX={k:{e:i for i,e in enumerate(P[k])} for k in P}
PERM={k:tuple(permutations(range(k))) for k in P}

def arc(k,code,i,j):return bool(code>>IX[k][tuple(sorted((i,j)))]&1)==(i<j)
def sub(k,code,v):return sum(1<<l for l,(i,j) in enumerate(P[len(v)]) if arc(k,code,v[i],v[j]))
C={1:{0:0}}
for k in range(2,N+1):
 c={}
 for x in range(1<<len(P[k])):
  if x not in c:
   for p in PERM[k]:c[sub(k,x,p)]=x
 C[k]=c
REPS={k:sorted(set(c.values())) for k,c in C.items()}

def partitions(v):
 if not v:yield ();return
 a,*v=v
 for p in partitions(v):
  yield ((a,),)+p
  for i,b in enumerate(p):yield p[:i]+((a,)+b,)+p[i+1:]

@lru_cache(None)
def decompositions(k,x):
 out=[]
 for pp in partitions(tuple(range(k))):
  if len(pp)<2:continue
  pp=tuple(sorted(pp,key=min)); valid=all(len({arc(k,x,a,b) for a in A for b in B})==1 for A,B in combinations(pp,2))
  if not valid:continue
  q=len(pp); r=sub(k,x,[a[0] for a in pp]); blocks=tuple((len(a),C[len(a)][sub(k,x,a)]) for a in pp)
  single=tuple(i for i,a in enumerate(pp) if len(a)==1)
  out.append((q,r,blocks,single,pp))
 return out

def feedback_one(k,x):
 return any(sum(not arc(k,x,p[i],p[j]) for i,j in P[k])<=1 for p in PERM[k])

def present(kind,n,code):
 f=host_arc(kind,n,code); pres={1:{0}}
 for k in range(2,N+1):
  ss=((0,)+s for s in combinations(range(1,n),k-1)) if kind=='c' else combinations(range(n),k)
  pres[k]={C[k][sum(1<<l for l,(i,j) in enumerate(P[k]) if f(s[i],s[j]))] for s in ss}
 return pres

def tower(kind,n,code,targets):
 f=host_arc(kind,n,code);pres=present(kind,n,code)
 @lru_cache(None)
 def emb(k,x):
  if k==1:return True
  return any(C[q][r] in pres[q] and all(emb(*b) for b in blocks) for q,r,blocks,single,pp in decompositions(k,x))
 cand=[x for x in targets if not emb(N,x)]
 if not cand:return set()
 tab={k:defaultdict(int) for k in range(2,N+1)}
 for idx,x in enumerate(cand):
  for q,r,blocks,single,pp in decompositions(N,x):
   if len(single)<2 or not all(emb(*b) for b in blocks):continue
   for p in PERM[q]:
    z=sub(q,r,p);si=set(single)
    for l,(i,j) in enumerate(P[q]):
     if p[i] in si and p[j] in si:tab[q][(z,l)]|=1<<idx
 edges=tuple((0,d) for d in range(1,n//2+1)) if kind=='c' else tuple(combinations(range(n),2)); cover={e:0 for e in edges}
 for k in range(2,N+1):
  if not tab[k]:continue
  ss=((0,)+s for s in combinations(range(1,n),k-1)) if kind=='c' else combinations(range(n),k)
  for s in ss:
   z=sum(1<<l for l,(i,j) in enumerate(P[k]) if f(s[i],s[j]))
   for l,(i,j) in enumerate(P[k]):
    e=s[i],s[j]
    if e in cover:cover[e]|=tab[k].get((z^(1<<l),l),0)
 allbits=(1<<len(cand))-1
 for bits in cover.values():allbits&=bits
 return {x for i,x in enumerate(cand) if allbits>>i&1}

def tower_coverage():
 targets=set(REPS[N])-{0}; simple={x for x in targets if feedback_one(N,x)}
 print('FEEDBACK ONE',sorted(simple),flush=True);targets-=simple
 result=set(simple)
 for k,n,c,t in CASES:
  hit=tower(k,n,c,targets)
  if hit:print('TOWER',k,n,c,sorted(hit),flush=True);targets-=hit;result|=hit
 print('TOWER/DENSE RESIDUAL',len(targets),sorted(targets),flush=True)
 return result

if __name__=='__main__':tower_coverage()
