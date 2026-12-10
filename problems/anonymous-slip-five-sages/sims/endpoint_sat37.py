#!/usr/bin/env python3
"""Exact SAT encoding of the ordered-neighbor five-sage model, conditioned
on a prescribed exact constant-interior-class set (matching).
Canonical matching order agrees with A29: increasing 60-bit masks modulo
all label permutations and reversal. No probabilistic pruning.
"""
from itertools import permutations, combinations
from collections import defaultdict, Counter
from pathlib import Path
import argparse, json

P=list(permutations(range(5),2)); T=list(permutations(range(5),3)); S=list(permutations(range(5)))
PI={p:i for i,p in enumerate(P)}; TI={t:i for i,t in enumerate(T)}
V=[(PI[s[:2]],40+TI[s[:3]],40+TI[s[1:4]],40+TI[s[2:]],20+PI[s[3:]]) for s in S]
O=[[i for i,v in enumerate(V) if j in v] for j in range(100)]
assert all(len(x)==6 for x in O)
CONFLICT=sorted({(a,b) for ss in O for a,b in combinations(ss,2)})
assert len(CONFLICT)==1260
C=[s for s in S if s[0]==0]; CI={s:i for i,s in enumerate(C)}
def cycle(s):
 i=s.index(0); return s[i:]+s[:i]
E=[tuple(sorted({CI[cycle(S[i])] for i in O[40+j]})) for j in range(60)]
assert all(len(e)==2 for e in E) and len(set(E))==60
A=[]
for p in S:
 for rev in (False,True):
  a=[(20 if rev else 0)+PI[tuple(p[x] for x in (t[::-1] if rev else t))] for t in P]
  a += [(0 if rev else 20)+PI[tuple(p[x] for x in (t[::-1] if rev else t))] for t in P]
  a += [40+TI[tuple(p[x] for x in (t[::-1] if rev else t))] for t in T]
  A.append(a)
assert len(A)==240 and len({tuple(a) for a in A})==240
for a in A:
 assert len(set(a))==100
 assert {frozenset(a[j] for j in v) for v in V}=={frozenset(v) for v in V}

def representatives(k):
 allm=[]
 for m in combinations(range(60),k):
  if len({v for e in m for v in E[e]})==2*k: allm.append(sum(1<<e for e in m))
 allm.sort(); seen=set(); reps=[]
 for mask in allm:
  if mask in seen: continue
  reps.append(mask); m=[e for e in range(60) if mask>>e&1]
  seen.update(sum(1<<(a[40+e]-40) for e in m) for a in A)
 assert len(seen)==len(allm)
 if k==3: assert (len(allm),len(reps))==(21740,109)
 if k==2: assert (len(allm),len(reps))==(1530,13)
 return reps

class CNF:
 def __init__(self): self.n=0; self.cl=[]; self.histcache={}
 def var(self): self.n+=1; return self.n
 def add(self,*l): self.cl.append(tuple(l))
 def one(self,n):
  q=[self.var() for i in range(n)]; self.add(*q)
  for a,b in combinations(q,2): self.add(-a,-b)
  return q
 def build(self,mask,sym=True,exact=True):
  self.X=[self.one(3) for _ in range(100)]
  H=[self.hist(v) for v in V]
  for a,b in CONFLICT:
   for h in H[a]: self.add(-H[a][h],-H[b][h])
  # Explicit reduced histograms for pairs sharing TWO views (three residual
  # views), and for all five pairwise rotations of a marked class. The first
  # addition is a redundant constraint, but may propagate earlier.
  for a,b in CONFLICT:
   va,vb=set(V[a]),set(V[b]); shared=va&vb
   if len(shared)==2:
    ha,hb=self.hist(va-shared),self.hist(vb-shared)
    for h in ha: self.add(-ha[h],-hb[h])
  ep=[self.hist((v[0],v[4])) for v in V]
  selected=[j for j in range(60) if mask>>j&1]
  for j in range(60):
   ss=O[40+j]
   if j in selected:
    for s in ss[1:]:
     for h in ep[s]: self.add(-ep[ss[0]][h],ep[s][h]); self.add(ep[ss[0]][h],-ep[s][h])
    pairs=[self.hist(set(V[s][1:4])-{40+j}) for s in ss]
    for a,b in combinations(pairs,2):
     for h in a: self.add(-a[h],-b[h])
    # Surjective six distinct pair types (redundant but useful propagation).
    for h in pairs[0]: self.add(*(a[h] for a in pairs))
   elif exact:
    for h in ep[ss[0]]: self.add(*(-ep[s][h] for s in ss))
  # Color normalization: any assignment can be renamed by first occurrence.
  firstcycle=C[min(v for e in selected for v in E[e])] if selected else C[0]
  front=[40+TI[tuple(firstcycle[(i+k)%5] for k in range(3))] for i in range(5)]
  order=front+[i for i in range(100) if i not in front]
  for k,i in enumerate(order):
   for c in (1,2): self.add(-self.X[i][c],*(self.X[j][c-1] for j in order[:k]))
  if sym:
   for a in A:
    if a==list(range(100)) or sum(1<<(a[40+e]-40) for e in selected)!=mask: continue
    for p in permutations(range(3)):
     # For the unconditioned k=0 layer only, compare the first cycle
     # against its images; compare all 100 coordinates when the first
     # cycle is stabilized. This is a safe subset of lex-leader clauses.
     o = order[:5] if not selected and {a[i] for i in front}!=set(front) else order
     self.lex(o,a,p)
  return self
 def hist(self,vs):
  key=tuple(sorted(vs))
  if key in self.histcache: return self.histcache[key]
  n=len(key); hs=[(a,b,n-a-b) for a in range(n+1) for b in range(n-a+1)]
  q=dict(zip(hs,self.one(len(hs))))
  # Exact threshold predicates for the three counts. For each k-subset,
  # if all are c, count >= k. For each (n-k+1)-subset, if none is c,
  # count < k. These jointly define the threshold over the one-hot colors.
  for c in range(3):
   for k in range(1,n+1):
    t=self.var(); x=[self.X[v][c] for v in key]
    for sub in combinations(x,k): self.add(t,*(-z for z in sub))
    for sub in combinations(x,n-k+1): self.add(-t,*sub)
    yes=[z for h,z in q.items() if h[c]>=k]; no=[z for h,z in q.items() if h[c]<k]
    for z in yes: self.add(-z,t)
    for z in no: self.add(-z,-t)
    self.add(-t,*yes); self.add(t,*no)
  self.histcache[key]=q; return q
 def lex(self,order,action,perm):
  # compare original assignment to action/color-permutation image: use
  # x_{a(i)} mapped by perm. Full group closed under inverse, so valid.
  # Prefix equality variables only need implication from equality; enforce
  # non-strict order while the prefix remains equal.
  prev=None
  for i in order:
   x,y=self.X[i],self.X[action[i]]; nxt=self.var(); pre=[] if prev is None else [-prev]
   for c in range(3):
    for d in range(3):
     if c>perm[d]: self.add(*pre,-x[c],-y[d])
     if c==perm[d]: self.add(*pre,-x[c],-y[d],nxt)
     else: self.add(-x[c],-y[d],-nxt)
   if prev is not None: self.add(-nxt,prev)
   prev=nxt
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n')
   for l in self.cl: f.write(' '.join(map(str,l))+' 0\n')

def check_model(mask,values,exact=True):
 colors=[next(c for c in range(3) if 3*i+c+1 in values) for i in range(100)]
 h=[tuple(Counter(colors[j] for j in v)[c] for c in range(3)) for v in V]
 assert all(h[a]!=h[b] for a,b in CONFLICT)
 got=0
 for j in range(60):
  p={tuple(sorted(colors[V[s][i]] for i in (0,4))) for s in O[40+j]}
  if len(p)==1: got|=1<<j
 assert (got==mask if exact else got&mask==mask)
 return ''.join(map(str,colors))

def main():
 p=argparse.ArgumentParser(); p.add_argument('k',type=int); p.add_argument('lo',type=int); p.add_argument('hi',type=int); p.add_argument('out'); p.add_argument('--no-sym',action='store_true'); p.add_argument('--at-least',action='store_true'); args=p.parse_args()
 reps=representatives(args.k); print('REPS',args.k,len(reps),flush=True); assert 0<=args.lo<=args.hi<=len(reps)
 out=Path(args.out); out.mkdir(parents=True,exist_ok=True)
 for r in range(args.lo,args.hi):
  m=reps[r]; q=CNF().build(m,not args.no_sym,not args.at_least); path=out/f'{args.k}-{r}.cnf'; q.write(path); print(r,m,q.n,len(q.cl),flush=True)
if __name__=='__main__': main()
