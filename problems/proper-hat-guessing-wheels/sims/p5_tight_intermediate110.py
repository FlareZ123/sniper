#!/usr/bin/env python3
"""Rank/gluing encoding with explicit saturation of intermediate lists.

For each view (a,c), exactly 2-repeat(c,a) blocked b require an
intermediate hit, where repeat is the unique repeat in the BU cover.
If repeat is false, every actual guess must be among the required b.
"""
import json,runpy,pathlib
base=runpy.run_path(str(pathlib.Path(__file__).with_name('p5_rank_modes110.py')))
E=base['E'];N=base['N'];mode=base['mode'];v=base['v'];add=base['add'];f=base['f'];vars=base['vars'];clauses=base['clauses'];path=base['path'];P=base['P'];neg=base['neg'];AND=base['AND'];OR=base['OR'];exact=base['exact'];t=base['base']['t']
assert mode=='full'
for i,(h,k) in enumerate(E):
 D=[a for a in range(10) if a not in (h,k)]
 for s in range(2):
  for a in D:
   for c in D:
    repeat=v('repeat',i,s,c,a)
    Q={b:AND(('required',i,s,a,c,b),[neg(P(i,s,c,b)),neg(f(s,h,b,a)),neg(f(s,k,b,a))]) if b not in (a,c) else False for b in D}
    # Exact cardinality: B has 3 rows, and its U-column sum is 1+repeat.
    exact(list(Q.values()),2,-repeat);exact(list(Q.values()),1,repeat)
    for b in D:
     add(neg(Q[b]),t(s,h,a,c,b),t(s,k,a,c,b))
    # Tight worlds: a non-required output would leave at most one hit.
    for z in (h,k):
     for b in range(10):
      if b not in (z,a,c):add(repeat,neg(t(s,z,a,c,b)),Q.get(b,False))
open(path+'.keys','w').write(json.dumps([[list(k),x] for k,x in vars.items()]))
with open(path+'.cnf','w') as out:
 print('p cnf',len(vars),len(clauses),file=out)
 for ls in clauses:print(*ls,0,file=out)
print('tight intermediate',len(vars),len(clauses))
