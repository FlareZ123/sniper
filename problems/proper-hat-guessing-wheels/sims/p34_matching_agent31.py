#!/usr/bin/env python3
"""Exact joint P3+P4 eight-colour split with the mandatory perfect matching.
The graph lex leaders use only permutations preserving the chosen matching.
"""
import argparse,itertools as I,pathlib,json,collections
from p34_tight_agent31 import CNF,Block,Q,ALL
MATCH={(0,1),(2,3),(4,5),(6,7)}
FREE=[e for e in ALL if e not in MATCH]
def group():
 for order in I.permutations(range(4)):
  for flips in I.product(range(2),repeat=4):
   yield tuple(2*order[x//2]+((x%2)^flips[x//2]) for x in Q)

def graph_census():
 pairs=list(I.combinations(range(4),2));P=list(group());idx={e:i for i,e in enumerate(FREE)}
 maps=[tuple(idx[tuple(sorted((p[a],p[b])))] for a,b in FREE) for p in P]
 def transform(m,p):return sum(((m>>i)&1)<<p[i] for i in range(24))
 options=[]
 for a,b in pairs:
  E=[(2*a+i,2*b+j) for i,j in I.product(range(2),repeat=2)];opts=[0]+[1<<idx[e] for e in E]+[(1<<idx[E[0]])|(1<<idx[E[3]]),(1<<idx[E[1]])|(1<<idx[E[2]])];options.append(opts)
 tris=[]
 for t in I.combinations(Q,3):
  E=list(I.combinations(t,2))
  if any(e in MATCH for e in E):continue
  tris.append(sum(1<<idx[e] for e in E))
 masks=set()
 for opts in I.product(*options):
  m=sum(opts)
  if not any(m&t==t for t in tris):masks.add(m)
 hist=collections.Counter(m.bit_count()+4 for m in masks);initial=len(masks);orbits=[]
 while masks:
  m=min(masks);O={transform(m,p) for p in maps};assert O<=masks;orbits.append(m);masks-=O
 print('distinguished-matching labelled graphs',initial,'orbits',len(orbits),'hist',sorted(hist.items()),flush=True)
 print('orbit histogram',sorted(collections.Counter(m.bit_count()+4 for m in orbits).items()),flush=True)
 # Drop the distinguished matching and canonicalize full graphs under S8.
 graph_orbits={};full=list(I.permutations(Q));edge_idx={e:i for i,e in enumerate(ALL)}
 for m in orbits:
  E=MATCH|{e for i,e in enumerate(FREE) if m>>i&1}
  # Isomorphism invariants cheap pruning; canonicalization via all permutations.
  d=tuple(sorted(sum(h in e for e in E) for h in Q));sig=(len(E),d)
  if sig not in graph_orbits:graph_orbits[sig]=[]
  canon=min(sum(1<<edge_idx[tuple(sorted((p[a],p[b])))] for a,b in E) for p in full)
  if canon not in graph_orbits[sig]:graph_orbits[sig].append(canon)
 print('unlabelled triangle-free graphs with perfect matching',sum(map(len,graph_orbits.values())),flush=True)
 return orbits

def build(lex,tablelex):
 C=CNF();P=Block(C,3,Q);R=Block(C,4,Q);Z={e:C.var(('choose',*e)) for e in ALL}
 for e in MATCH:C.add(Z[e])
 for a,b,c in I.combinations(Q,3):C.add(-Z[a,b],-Z[a,c],-Z[b,c])
 for e,z in Z.items():P.separate(e,z);R.separate(e,-z)
 R.alternating(2,Z)
 # Any selected F-edge between two matching pairs belongs to a cross matching.
 # This follows already from triangle clauses; graph order is the true lex leader.
 if lex:
  V=sorted(P.views,key=lambda v:(0 if len(v)==3 else 1 if v[2]==v[3] else 2,v))[:tablelex]
  for p in group():
   inv=tuple(p.index(x) for x in Q);prev=None
   for e in FREE:
    x=Z[e];y=Z[tuple(sorted(inv[h] for h in e))]
    if x==y:continue
    pre=[] if prev is None else [-prev];C.add(*pre,-x,y);nxt=C.var();C.add(*pre,-x,-y,nxt);C.add(*pre,x,y,nxt);prev=nxt
   for v in V:
    i,h,*obs=v;u=(i,inv[h],*(inv[x] for x in obs));assert u in P.legal
    if v==u and all(p[x]==x for x in P.legal[v]):continue
    pre=[] if prev is None else [-prev]
    for x,y in I.product(P.legal[v],P.legal[u]):
     if x>p[y]:C.add(*pre,-P.G[(*v,x)],-P.G[(*u,y)])
    nxt=C.var()
    for y in P.legal[u]:C.add(*pre,-P.G[(*v,p[y])],-P.G[(*u,y)],nxt)
    prev=nxt
  print('384 matching-preserving graph lex leaders, table prefix',tablelex,flush=True)
 return C,P,R,Z
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('prefix');p.add_argument('--lex',type=int,default=1);p.add_argument('--tablelex',type=int,default=0);p.add_argument('--census',action='store_true');p.add_argument('--model');a=p.parse_args()
 if a.census:graph_census()
 C,P,R,Z=build(a.lex,a.tablelex)
 if not a.model:C.write(a.prefix+'.cnf')
 else:
  pos={int(x) for l in pathlib.Path(a.model).read_text().splitlines() if l.startswith('v ') for x in l.split()[1:]};assert all(any(v in pos for v in c) for c in C.cl)
  E=[e for e,z in Z.items() if z in pos];F=[e for e in ALL if e not in E];T=P.table(pos);U=R.table(pos);P.verify(T,E);R.verify(U,F);pathlib.Path(a.prefix+'.json').write_text(json.dumps([{'n':3,'edges':E,'table':[[*v,x] for v,x in T.items()]},{'n':4,'edges':F,'table':[[*v,x] for v,x in U.items()]}]))
