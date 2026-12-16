#!/usr/bin/env python3
"""Necessary structural cuts for saturated P5, exact full model underneath."""
from full110 import build,neg
from endpoint110 import graph
from itertools import combinations
from pathlib import Path
import argparse,json

def sharpen(E,base='product',special=True,twins=True,rects=True):
 Q=range(10);N={h:set() for h in Q}
 for h,k in E:N[h].add(k);N[k].add(h)
 if base=='atlas':
  from atlas110 import build as abuild
  # Special complement normalization uses the path reflection; do not
  # also force the low-rank orientation of an unrelated edge.
  C=abuild(E,rank=False,sym=False)
 else:C=build(E,overlap=True)
 def v(i,s,c,b):return C.names.get(('V',i,s,c,b),False)
 def u(i,s,b,a):
  if b==a:return True
  if base=='atlas':return C.names.get(('U',i,s,b,a),False)
  h,k=E[i];return C.OR(('U',i,s,b,a),[C.names.get(('F',s,h,b,a),False),C.names.get(('F',s,k,b,a),False)])
 idx={frozenset(e):i for i,e in enumerate(E)};comp={}
 for i,(h,k) in enumerate(E):
  D=[x for x in Q if x not in (h,k)]
  # The neighbors of k other than h can be guessed only by h, and vice versa.
  for z,w in ((h,k),(k,h)):
   for c,d in combinations(sorted(N[w]-{z}),2):
    cs=[]
    for s in range(2):
     o=C.var('forcedcomp',i,s,c,d);comp[i,s,c,d]=o;cs.append(o)
     for b in D:
      C.eq(v(i,s,c,b),neg(v(i,s,d,b)),o)
      # Complement V rows imply disjoint U rows by BU=J+P; forced
      # targets then also have disjoint columns (cross-diagonals absent).
      C.add(-o,neg(u(i,s,c,b)),neg(u(i,s,d,b)))
      C.add(-o,neg(u(i,s,b,c)),neg(u(i,s,b,d)))
    C.add(*cs)
  if twins:
   for s in range(2):
    for tr in range(2):
     eq={}
     def a(c,b):return v(i,s,b,c) if tr else v(i,s,c,b)
     for c,d in combinations(D,2):
      ds=[]
      for b in D:
       x,y=a(c,b),a(d,b);q=C.OR(('diff',i,s,tr,c,d,b),[C.AND(('diffa',i,s,tr,c,d,b),[x,neg(y)]),C.AND(('diffb',i,s,tr,c,d,b),[neg(x),y])]);ds.append(q)
      z=neg(C.OR(('neq',i,s,tr,c,d),ds));eq[c,d]=z
     for c,d,e in combinations(D,3):C.add(neg(eq[c,d]),neg(eq[c,e]))
 if rects:
  # Every middle edge hit rectangle on a length-three path is covered by
  # the two outside rectangles, on the palette common to the path.
  paths=set()
  for a in Q:
   for b in N[a]:
    for c in N[b]-{a}:
     for d in N[c]-{a,b}:
      p=(a,b,c,d)
      if p<p[::-1]:paths.add(p)
  for p in sorted(paths):
   i,j,k=[idx[frozenset(e)] for e in zip(p,p[1:])];D=[x for x in Q if x not in p]
   for c in D:
    S=[b for b in D if b!=c]
    for b in S:
     for s in range(2):C.add(neg(v(j,s,c,b)),v(i,s,c,b),v(k,s,c,b))
     for d in S:
      l,r=v(j,0,c,b),v(j,1,c,d)
      C.add(neg(l),neg(r),v(i,0,c,b),v(k,1,c,d));C.add(neg(l),neg(r),v(i,1,c,d),v(k,0,c,b))
 if special and sorted(map(len,[N[h] for h in Q]))==[0,0,0,0,0,1,2,2,2,3]:
  h=next(h for h in Q if len(N[h])==3);leaf=next(x for x in N[h] if len(N[x])==1);c,d=sorted(N[h]-{leaf});op=next(x for x in N[c]&N[d] if x!=h);i=idx[frozenset((h,leaf))];free=[x for x in Q if not N[x]]
  assert len(free)==5 and N[op]=={c,d}
  # Reflect the physical path to choose the complementary left rows, swap
  # the two cycle neighbors if needed so the first row contains the
  # opposite cycle hub, then relabel the inactive colors.
  C.add(comp[i,0,c,d]);row={d,op,*free[:2]}
  for b in Q:
   if b not in (h,leaf):C.add(v(i,0,c,b) if b in row else neg(v(i,0,c,b)))
  # F_h(c) and F_h(d) have equal membership for target op from two-edge
  # gluing, and disjointness of U rows forces both memberships false.
  if base=='product':
   C.add(neg(C.names.get(('F',0,h,c,op),False)));C.add(neg(C.names.get(('F',0,h,d,op),False)))
 return C

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('signature');p.add_argument('output');p.add_argument('--base',choices=['product','atlas'],default='product');p.add_argument('--no-special',action='store_true');p.add_argument('--no-twins',action='store_true');p.add_argument('--no-rects',action='store_true');a=p.parse_args();E=graph(a.signature) if ',' in a.signature else [tuple(map(int,e)) for e in a.signature.split()];C=sharpen(E,a.base,not a.no_special,not a.no_twins,not a.no_rects);C.write(a.output);Path(a.output+'.keys').write_text(json.dumps([[list(k),v] for k,v in C.names.items()]));print(a.signature,len(C.names),len(C.cl),flush=True)
