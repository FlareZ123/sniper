#!/usr/bin/env python3
"""Cross-edge disjointness of forced center rectangles for distance-two targets."""
from cuts110 import sharpen
from full110 import neg
from endpoint110 import graph
from itertools import combinations
from pathlib import Path
import argparse,json

def cross(E,base='product',special=True,twins=True,rects=True):
 C=sharpen(E,base,special,twins,rects)
 Q=range(10);N={h:set() for h in Q}
 for h,k in E:N[h].add(k);N[k].add(h)
 idx={frozenset(e):i for i,e in enumerate(E)}
 def v(i,s,c,b):return C.names.get(('V',i,s,c,b),False)
 O={}
 for h in Q:
  # A target c at distance two through neighbor k is forced to h's
  # middle table, since k may not guess its neighbor c.
  pairs=sorted((k,c) for k in N[h] for c in N[k]-{h})
  for (k,c),(l,d) in combinations(pairs,2):
   if c==d or k==l:continue
   i,j=idx[frozenset((h,k))],idx[frozenset((h,l))];D=[x for x in Q if x not in (h,k,l)]
   opts=[]
   for s in range(2):
    z=C.var('crossdisj',h,k,c,l,d,s);O[h,k,c,l,d,s]=z;opts.append(z)
    for b in D:C.add(-z,neg(v(i,s,c,b)),neg(v(j,s,d,b)))
    # Each restricted projection has size 3 or 4 in common 7-set.
    # Disjointness implies at least one deletion and at least one cross-target.
    C.add(-z,v(i,s,c,l),v(j,s,d,k));C.add(-z,v(i,s,c,d),v(j,s,d,c))
   C.add(*opts)
 if special and all(len(N[h]) in (0,2) for h in Q) and len(E)>=6:
  # For one connected cycle, normalize the disjoint side at h and order
  # inactive colors by the two disjoint row sets, then their complement.
  h=next(h for h in Q if N[h]);k,l=sorted(N[h]);c=next(iter(N[k]-{h}));d=next(iter(N[l]-{h}));assert c!=d
  i,j=idx[frozenset((h,k))],idx[frozenset((h,l))]
  C.add(O[h,k,c,l,d,0]);C.add(v(j,0,d,k))
  free=[x for x in Q if not N[x]]
  for a,b in zip(free,free[1:]):
   A,B=v(i,0,c,a),v(j,0,d,a);AA,BB=v(i,0,c,b),v(j,0,d,b)
   C.add(neg(AA),A);C.add(neg(AA),A,B);C.add(neg(BB),A,B)
 return C

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('signature');p.add_argument('output');p.add_argument('--base',choices=['product','atlas'],default='product');p.add_argument('--no-special',action='store_true');p.add_argument('--no-twins',action='store_true');p.add_argument('--no-rects',action='store_true');a=p.parse_args();E=graph(a.signature) if ',' in a.signature else [tuple(map(int,e)) for e in a.signature.split()];C=cross(E,a.base,not a.no_special,not a.no_twins,not a.no_rects);C.write(a.output);Path(a.output+'.keys').write_text(json.dumps([[list(k),v] for k,v in C.names.items()]));print(a.signature,len(C.names),len(C.cl),flush=True)
