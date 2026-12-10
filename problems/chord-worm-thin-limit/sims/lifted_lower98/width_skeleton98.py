#!/usr/bin/env python3
"""Exact replay of an orientation tree without storing every proposed dual.
SciPy generates candidate dual multipliers afresh; every leaf is checked
using exact rational arithmetic. No numerical optimality is trusted.
"""
from fractions import Fraction as F
from types import SimpleNamespace
from pathlib import Path
from graph_pool import pool,orient,energy
from midpoint98 import MidBox
import argparse,json

def verify(data):
 target=F(data['target']);assert target>0
 G=pool();anchor=G[0];base=[orient(g) for g in G[1:]];extra=[]
 for raw in data['graphs']:
  g=tuple((F(x),F(y)) for x,y in raw)
  assert 2<=len(g)<=128 and g[0]==(0,0) and g[-1]==(1,0) and all(a<b for (a,y),(b,z) in zip(g,g[1:])) and energy(g)<=1
  extra.append(orient(g))
 arrays=base+extra;mod=SimpleNamespace(target=target,M=2*target,D=F(0),anchor=anchor,arrays=arrays)
 assert len(arrays[0])==2
 stack=[()];tokens=iter(data['tree']);nodes=leaves=depth=0;low=F(4)
 while stack:
  A=stack.pop();nodes+=1;depth=max(depth,len(A));j=next(tokens);assert type(j) is int
  if j==0:
   assert A
   box=MidBox(mod,tuple((g,o,F(0),F(0)) for g,o in A));r,b,w=box.solve();assert b is not None and b>=target,(A,r.fun,b)
   # Explicitly repeat the rational check independently of the proposal.
   b2=box.dual(w);assert b2==b and b2>=target;low=min(low,b2);leaves+=1
  else:
   g=j-1 if j>0 else len(base)-j-1
   assert 0<=g<len(arrays) and g not in {i for i,o in A}
   if not A:assert g==0;children=[((0,0),)]
   else:children=[A+((g,o),) for o in range(len(arrays[g]))]
   stack.extend(reversed(children))
 assert next(tokens,None) is None
 print('EXACT SKELETON PASS',nodes,'nodes',leaves,'leaves','depth',depth,'graphs',len(extra),'minimum',low,float(low),flush=True)
 return nodes,leaves,low

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('fixture',nargs='?',default=str(Path(__file__).with_name('width3935_skeleton.json')));a=p.parse_args();verify(json.loads(Path(a.fixture).read_text()))
