#!/usr/bin/env python3
"""Arc-consistent ternary table plus exact shared-translation channels."""
from residual25 import ordered
from translation_replay25 import CNF
from collections import defaultdict
import numpy as np

def strongtable(q,vs,rows):
 base=len(q.cl);todo=[];const={}
 for j,v in enumerate(vs):
  if len(set(rows[:,j]))==1:const[int(v)]=int(rows[0,j]);q.add(q.x(int(v),int(rows[0,j])))
  else:todo.append(j)
 chosen=[]
 while todo:
  j=min(todo,key=lambda j:(len(np.unique(rows[:,chosen+[j]],axis=0)),j));chosen.append(j);todo.remove(j)
 R=sorted(set(map(tuple,rows[:,chosen].tolist())));assert len(R)==len(rows)
 variables=[int(vs[j]) for j in chosen];layers=[{} for _ in variables];nodes={};terminal=q.var();q.add(terminal)
 def build(t,depth):
  if depth==len(variables):return terminal
  arcs=[]
  for c in range(3):
   child=[w for w in t if w[depth]==c];arcs.append(build(child,depth+1) if child else 0)
  key=tuple(arcs)
  if key in layers[depth]:return layers[depth][key]
  v=q.var();layers[depth][key]=v;nodes[v]=(depth,key);return v
 root=build(R,0);q.add(root);incoming=defaultdict(list);support=defaultdict(list);edges={}
 for n,(d,arcs) in nodes.items():
  out=[]
  for c,w in enumerate(arcs):
   x=q.x(variables[d],c)
   if not w:q.add(-n,-x);continue
   e=q.var();edges[n,c]=e;out.append(e);incoming[w].append(e);support[d,c].append(e)
   q.add(-e,n);q.add(-e,x);q.add(-e,w);q.add(-n,-x,e)
  q.add(-n,*out)
 for n in list(nodes)+[terminal]:
  if n!=root:q.add(-n,*incoming[n])
 for d,v in enumerate(variables):
  for c in range(3):q.add(-q.x(v,c),*support[d,c])
 for r in R:
  live={terminal};u=root;values={q.x(v,int(c)) for v,c in zip(variables,r)}|{q.x(v,c) for v,c in const.items()}
  for c in r:live.add(u);live.add(edges[u,c]);u=nodes[u][1][c];assert u!=0
  assert u==terminal;values|=live
  assert all(any((x>0)==(abs(x) in values) for x in cl) for cl in q.cl[base:])
 return len(nodes)

def formula(D,mask,o,a,b,mode='strong'):
 vs,R,ids,p=ordered(D,o,mask);assert 0<=a<b<=len(ids);R,ids,p=R[a:b],ids[a:b],p[a:b];q=CNF().build(o,'hybrid' if mode=='strong-hybrid' else 'translate')
 for c in range(100):
  if c not in set(p):q.add(-(313+c//10),-(323+c%10))
 nodes=strongtable(q,vs,R);return q,ids,nodes
