#!/usr/bin/env python3
"""Exact equality-matching encoding. A multiset collision is equivalent to
one bijection pairing equal colors; forbid every bijection. This avoids all
histogram variables, uses at most 4 literals per ordinary conflict clause.
"""
from endpoint_sat37 import *
from itertools import product

class EqualityCNF(CNF):
 def __init__(self):super().__init__();self.ecache={};self.pcache={}
 def eqlit(self,a,b):
  if a==b:return self.true
  a,b=sorted((a,b));key=(a,b)
  if key in self.ecache:return self.ecache[key]
  z=self.var();self.ecache[key]=z
  for c in range(3):
   # Equal colors force z; if z holds the two one-hot choices agree.
   self.add(-self.X[a][c],-self.X[b][c],z)
   self.add(-z,-self.X[a][c],self.X[b][c])
   self.add(-z,-self.X[b][c],self.X[a][c])
  return z
 def neqhist(self,a,b):
  aa,bb=set(a),set(b);shared=aa&bb;a=sorted(aa-shared);b=sorted(bb-shared);assert len(a)==len(b)
  for p in permutations(b):self.add(*(-self.eqlit(u,v) for u,v in zip(a,p)))
 def eqpair(self,a,b):
  a,b=tuple(sorted(a)),tuple(sorted(b));key=tuple(sorted((a,b)))
  if key in self.pcache:return self.pcache[key]
  x,y=a;z,w=b;p,q,r,s=self.eqlit(x,z),self.eqlit(y,w),self.eqlit(x,w),self.eqlit(y,z)
  h=self.var();self.pcache[key]=h
  # h iff (p and q) or (r and s).
  self.add(-p,-q,h);self.add(-r,-s,h)
  for u in (p,q):
   for v in (r,s):self.add(-h,u,v)
  return h
 def build(self,mask,sym=True,exact=True,table=True,normalize=True):
  self.X=[self.one(3) for _ in range(100)];self.true=self.var();self.add(self.true)
  for a,b in CONFLICT:self.neqhist(V[a],V[b])
  ep=[(v[0],v[4]) for v in V];selected=[j for j in range(60) if mask>>j&1]
  for j in range(60):
   ss=O[40+j];h=[self.eqpair(ep[ss[0]],ep[s]) for s in ss[1:]]
   if j in selected:
    for z in h:self.add(z)
    pairs=[tuple(sorted(set(V[s][1:4])-{40+j})) for s in ss]
    for a,b in combinations(pairs,2):self.neqhist(a,b)
    if table:
     vs=sorted({v for pair in pairs for v in pair});vi={v:i for i,v in enumerate(vs)}; assert len(vs)==8
     pp=[(vi[a],vi[b]) for a,b in pairs]
     rows=[t for t in product(range(3),repeat=8) if len({tuple(sorted((t[a],t[b]))) for a,b in pp})==6]
     assert len(rows)==24;zs=self.one(len(rows))
     for z,t in zip(zs,rows):
      for v,c in zip(vs,t):self.add(-z,self.X[v][c])
     for i,v in enumerate(vs):
      for c in range(3):self.add(-self.X[v][c],*(z for z,t in zip(zs,rows) if t[i]==c))
   elif exact:self.add(*(-z for z in h))
  firstcycle=C[min(v for e in selected for v in E[e])] if selected else C[0]
  front=[40+TI[tuple(firstcycle[(i+k)%5] for k in range(3))] for i in range(5)]
  order=front+[i for i in range(100) if i not in front]
  if normalize:
   for k,i in enumerate(order):
    for c in (1,2):self.add(-self.X[i][c],*(self.X[j][c-1] for j in order[:k]))
  if sym:
   for a in A:
    if a==list(range(100)) or sum(1<<(a[40+e]-40) for e in selected)!=mask:continue
    for p in permutations(range(3)):
     o=order[:5] if not selected and {a[i] for i in front}!=set(front) else order
     self.lex(o,a,p)
  return self

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('lo',type=int);p.add_argument('hi',type=int);p.add_argument('out');p.add_argument('--no-sym',action='store_true');p.add_argument('--at-least',action='store_true');p.add_argument('--no-table',action='store_true');a=p.parse_args()
 reps=representatives(a.k);out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
 for r in range(a.lo,a.hi):
  m=reps[r];q=EqualityCNF().build(m,not a.no_sym,not a.at_least,not a.no_table);q.write(out/f'{a.k}-{r}.cnf');print(r,m,q.n,len(q.cl),flush=True)
if __name__=='__main__':main()
