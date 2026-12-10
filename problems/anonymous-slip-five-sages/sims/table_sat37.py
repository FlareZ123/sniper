#!/usr/bin/env python3
"""Redundant exact table support on the selected constant classes.
This imports the base deterministic CNF, so its semantics are unchanged.
"""
from endpoint_sat37 import *
from itertools import product

def tables(q,mask):
 for j in range(60):
  if not (mask>>j&1): continue
  ss=O[40+j]
  pairs=[tuple(sorted(set(V[s][1:4])-{40+j})) for s in ss]
  vs=sorted({v for pair in pairs for v in pair}); vi={v:i for i,v in enumerate(vs)}
  assert len(vs)==8
  pp=[(vi[a],vi[b]) for a,b in pairs]
  rows=[t for t in product(range(3),repeat=len(vs)) if len({tuple(sorted((t[a],t[b]))) for a,b in pp})==6]
  assert len(rows)==24,(j,len(rows))
  selectors=q.one(len(rows))
  for z,t in zip(selectors,rows):
   for v,c in zip(vs,t): q.add(-z,q.X[v][c])
  for i,v in enumerate(vs):
   for c in range(3): q.add(-q.X[v][c],*(z for z,t in zip(selectors,rows) if t[i]==c))
  # For each of the six endpoint pair types, the color support of every
  # participating view is contained in the type's support.
  for s in ss:
   a,b=V[s][0],V[s][4]; ep=q.hist((a,b))
   for h,z in ep.items():
    for c in range(3):
     if h[c]==0: q.add(-z,-q.X[a][c]); q.add(-z,-q.X[b][c])
     if h[c]==2: q.add(-z,q.X[a][c]); q.add(-z,q.X[b][c])
 return q

def main():
 p=argparse.ArgumentParser(); p.add_argument('k',type=int); p.add_argument('lo',type=int); p.add_argument('hi',type=int); p.add_argument('out'); p.add_argument('--no-sym',action='store_true'); a=p.parse_args()
 reps=representatives(a.k); out=Path(a.out); out.mkdir(parents=True,exist_ok=True)
 for r in range(a.lo,a.hi):
  m=reps[r]; q=tables(CNF().build(m,not a.no_sym),m); q.write(out/f'{a.k}-{r}.cnf'); print(r,m,q.n,len(q.cl),flush=True)
if __name__=='__main__': main()
