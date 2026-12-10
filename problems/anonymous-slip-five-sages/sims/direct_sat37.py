#!/usr/bin/env python3
"""Direct color-clause CNF after unconditional endpoint equalities and
(optional) canonical residual cube. Enumerates every forbidden assignment
of each conflict's *uncanceled* component variables. No histogram auxiliaries
for ordinary conflicts, and no heuristic pruning.
"""
from cube_sat37 import *
from functools import lru_cache

class DSU:
 def __init__(self):self.p=list(range(100))
 def root(self,a):
  while self.p[a]!=a:a=self.p[a]
  return a
 def union(self,a,b):
  a,b=self.root(a),self.root(b)
  if a==b:return False
  self.p[max(a,b)]=min(a,b);return True

def forced_equalities(selected):
 d=DSU();change=True;ep=[(v[0],v[4]) for v in V]
 while change:
  change=False
  for j in selected:
   pairs=[tuple(d.root(x) for x in ep[s]) for s in O[40+j]]
   if any(a==b for a,b in pairs):
    z=pairs[0][0]
    for a,b in pairs:change|=d.union(z,a);change|=d.union(z,b)
   for (a,b),(c,e) in combinations(pairs,2):
    if a==c:change|=d.union(b,e)
    if a==e:change|=d.union(b,c)
    if b==c:change|=d.union(a,e)
    if b==e:change|=d.union(a,c)
 return [d.root(i) for i in range(100)]

@lru_cache(None)
def forbidden(coeff,offset):
 rows=[]
 for w in product(range(3),repeat=len(coeff)):
  d=list(offset)
  for a,c in zip(coeff,w):d[c]+=a
  if d==[0,0,0]:rows.append(w)
 return rows

class DirectCNF(EqualityCNF):
 def build(self,mask,front=(),row=(),group=None,canonical=False,hybrid=False):
  self.X=[self.one(3) for _ in range(100)];self.true=self.var();self.add(self.true)
  selected=[j for j in range(60) if mask>>j&1];d=forced_equalities(selected);known=dict(zip(front,row))
  for v,c in known.items():self.add(self.X[v][c])
  for v,z in enumerate(d):
   if v!=z:
    for c in range(3):self.add(-self.X[v][c],self.X[z][c]);self.add(self.X[v][c],-self.X[z][c])
  for a,b in CONFLICT:
   ct=Counter(d[v] for v in V[a]);ct.subtract(d[v] for v in V[b]);offset=[0,0,0]
   for v,c in known.items():offset[c]+=ct.pop(v,0)
   # Sorting by coefficients makes the exact forbidden word table reusable.
   pairs=sorted((n,v) for v,n in ct.items() if n);coeff=tuple(n for n,v in pairs);vs=[v for n,v in pairs]
   for w in forbidden(coeff,tuple(offset)):self.add(*(-self.X[v][c] for v,c in zip(vs,w)))
  if hybrid:
   for a,b in CONFLICT:self.neqhist(V[a],V[b])
  ep=[(d[v[0]],d[v[4]]) for v in V]
  for j in range(60):
   ss=O[40+j];h=[self.eqpair(ep[ss[0]],ep[s]) for s in ss[1:]]
   if j in selected:
    for z in h:self.add(z)
    # The residual all-different is redundant but helps when not fixed by cube.
    pairs=[tuple(sorted(set(V[s][1:4])-{40+j})) for s in ss]
    for a,b in combinations(pairs,2):self.neqhist(a,b)
   else:self.add(*(-z for z in h))
  if group is None:
   group=[a for a in A if sum(1<<(a[40+j]-40) for j in selected)==mask]
  if front:
   rest=[i for i in range(100) if i not in known]
   for a in group:
    for p in permutations(range(3)):
     if all(known[v]==p[known[a[v]]] for v in front):
      if a==list(range(100)) and p==(0,1,2):continue
      self.lex(rest,a,p)
  else:
   first=C[min(v for e in selected for v in E[e])] if selected else C[0]
   if canonical and selected:
    front,rows,group,raw=patterns(mask);zs=self.one(len(rows))
    for z,t in zip(zs,rows):
     for v,c in zip(front,t):self.add(-z,self.X[v][c])
    for i,v in enumerate(front):
     for c in range(3):self.add(-self.X[v][c],*(z for z,t in zip(zs,rows) if t[i]==c))
    print("CANONICAL PATTERNS",len(rows),"of",raw,flush=True)
   else:front=[40+TI[tuple(first[(i+k)%5] for k in range(3))] for i in range(5)]
   order=front+[i for i in range(100) if i not in front]
   for k,i in enumerate(order):
    for c in (1,2):self.add(-self.X[i][c],*(self.X[j][c-1] for j in order[:k]))
   for a in group:
    if a==list(range(100)):continue
    for p in permutations(range(3)):
     o=order[:5] if not selected and {a[i] for i in front}!=set(front) else order
     self.lex(o,a,p)
  return self

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('r',type=int);p.add_argument('out');p.add_argument('--cube',type=int,default=None);p.add_argument('--canonical',action='store_true');p.add_argument('--hybrid',action='store_true');a=p.parse_args();m=representatives(a.k)[a.r];out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
 if a.cube is None:q=DirectCNF().build(m,canonical=a.canonical,hybrid=a.hybrid);name=f'{a.k}-{a.r}.cnf'
 else:
  front,rows,group,raw=patterns(m);q=DirectCNF().build(m,front,rows[a.cube],group,hybrid=a.hybrid);name=f'{a.k}-{a.r}-{a.cube}.cnf'
 q.write(out/name);print(name,q.n,len(q.cl),'DSU components',len(set(forced_equalities([j for j in range(60) if m>>j&1]))),flush=True)
if __name__=='__main__':main()
