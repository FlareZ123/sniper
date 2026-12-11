#!/usr/bin/env python3
"""Exact saturated P5 model via cubic Lehman atlas, with permutation symmetry cuts.

For each edge and side choose a canonical U and B with B U = J + I.
Three independent permutations of the centre, inner, and outer palettes
transport B,U. This replaces the 8^3 product auxiliaries. Then impose exact
local splitting and orthogonality of the transported losing-prefix projections.
"""
from full110 import Cnf,neg
from endpoint110 import graph
from itertools import combinations,permutations
from collections import defaultdict
from pathlib import Path
import argparse,json

BASE_U=[(7,56,70,100,112,131,137,152),(7,50,76,100,112,131,137,152)]
BASE_B=[];AUT=[]
for U in BASE_U:
 B=[]
 for a in range(8):
  choices=[m for t in combinations(range(8),3) for m in [sum(1<<x for x in t)] if all(sum(U[b]>>c&1 for b in t)==1+(a==c) for c in range(8))]
  assert len(choices)==1;B+=choices
 BASE_B.append(tuple(B))
 rows=set(U);auts=[]
 for p in permutations(range(8)):
  W=tuple(sum(1<<p[c] for c in range(8) if u>>c&1) for u in U)
  if set(W)==rows:auts.append(tuple(U.index(w) for w in W))
 AUT.append(sorted(set(auts)))

def build(E,mode='full',rank=True,sym=True,overlap=False):
 Q=range(10);N={h:set() for h in Q}
 for h,k in E:N[h].add(k);N[k].add(h)
 C=Cnf();V={};U={};views=defaultdict(list)
 def v(i,s,c,b):return V.get((i,s,c,b),False)
 def u(i,s,b,a):return U.get((i,s,b,a),False)
 idx={frozenset(e):i for i,e in enumerate(E)}
 def obligation(view,r,h,k,c):
  if r is not False:views[view].append((r,h,k,c))
 for i,(h,k) in enumerate(E):
  D=[x for x in Q if x not in (h,k)]
  for s in range(2):
   typ=C.var('type',i,s)
   P={}
   for z in range(3):
    for c in D:
     for j in range(8):P[z,c,j]=C.var('perm',i,s,z,c,j)
     C.exact([P[z,c,j] for j in range(8)],1)
    for j in range(8):C.exact([P[z,c,j] for c in D],1)
   if sym:
    # Lex minimum of the inner-palette permutation under the row actions
    # of the chosen U automorphism group. Such a simultaneous automorphism
    # also transports B's repeat rows, so no physical matrix changes.
    for t,auts in enumerate(AUT):
     g=typ if t else -typ
     for p in auts:
      if p==tuple(range(8)):continue
      pre=g
      for c in D:
       for j in range(8):
        if j>p[j]:C.add(neg(pre),-P[1,c,j])
       fix=C.OR(('fix',i,s,t,p,c),[P[1,c,j] for j in range(8) if j==p[j]])
       pre=C.AND(('pref',i,s,t,p,c),[pre,fix])
    if i==0 and s==0:
     inactive=[c for c in D if not N[c]]
     for c,d in zip(inactive,inactive[1:]):
      for j in range(8):
       for k0 in range(j+1):C.add(-P[1,c,j],-P[1,d,k0])
   # B0: canonical centre row -> canonical inner column.
   # U0: canonical inner row -> canonical outer column.
   for z,(T0,T1) in enumerate(zip((BASE_B[0],BASE_U[0]),(BASE_B[1],BASE_U[1]))):
    W={}
    for c in D:
     for j in range(8):
      w=C.var('row',i,s,z,c,j);W[c,j]=w
      for t,T in enumerate((T0,T1)):
       for r in range(8):C.add(-typ if t else typ,-P[z,c,r],w if T[r]>>j&1 else -w)
    for c in D:
     for b in D:
      if z==0:
       if c==b:bit=False
       else:
        V[i,s,c,b]=C.var('V',i,s,c,b);bit=-V[i,s,c,b]
      else:
       if c==b:bit=True
       else:
        U[i,s,c,b]=C.var('U',i,s,c,b);bit=U[i,s,c,b];obligation(('F',s,c,c),bit,h,k,b)
       if c==b:U[i,s,c,b]=True
      for j in range(8):C.eq(W[c,j],bit,P[z+1,b,j])
   # Implied degree bounds, kept for direct propagation.
   for c in D:
    C.exact([v(i,s,c,b) for b in D],4);C.exact([v(i,s,b,c) for b in D],4)
    C.exact([u(i,s,c,b) for b in D],3);C.exact([u(i,s,b,c) for b in D],3)
   for a in D:
    for c in D:
     for b in D:
      if b in (a,c):continue
      req=C.AND(('req',i,s,a,c,b),[neg(v(i,s,c,b)),neg(u(i,s,b,a))]);obligation(('T',s,a,c),req,h,k,b)
  for b in D:
   for d in D:
    rect=[]
    for c in D:
     z=C.AND(('rect',i,c,b,d),[v(i,0,c,b),v(i,1,c,d)]);rect.append(z);obligation(('M',0,b,d),z,h,k,c)
    C.exact(rect,2)
  if rank:
   S=[(s,tr) for s in range(2) for tr in range(2) if not(i==0 and s==1)]
   opts=[C.var('orientation',i,s,tr) for s,tr in S];C.exact(opts,1)
   for (s,tr),sel in zip(S,opts):
    match={};dups=[]
    def a(b,d):return v(i,s,d,b) if tr else v(i,s,b,d)
    for b,d in combinations(D,2):
     z=C.var('match',i,s,tr,b,d);match[b,d]=match[d,b]=z;C.add(-z,sel)
     y=C.var('dup',i,s,tr,b,d);dups.append(y);C.add(-y,sel)
     for c in D:C.eq(a(b,c),neg(a(d,c)),z);C.eq(a(b,c),a(d,c),y)
    for b in D:C.exact([match[b,d] for d in D if d!=b],1,sel)
    C.add(-sel,*dups)
 for h in Q:
  for c in Q:
   if c==h or c in N[h]:continue
   common=N[h]&N[c]
   for k in sorted(common):
    i=idx[frozenset((h,k))]
    for l in sorted(N[h]-{k}):
     j=idx[frozenset((h,l))]
     for s in range(2):
      for b in Q:
       if b not in (h,k,l,c):C.add(neg(v(i,s,c,b)),v(j,s,c,b))
 for view,obs in sorted(views.items()):
  p,s,a,b=view
  legal={h:tuple(c for c in Q if c not in (a,b,h) and (p=='T' or c not in N[h])) for h in Q if h not in (a,b) and N[h]}
  if mode=='coupled' and p=='T':continue
  G={}
  for h,L in legal.items():
   for c in L:G[h,c]=C.var('G',*view,h,c)
   for c,d in combinations(L,2):C.add(-G[h,c],-G[h,d])
  for r,h,k,c in obs:C.add(neg(r),G.get((h,c),False),G.get((k,c),False))
 return C

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('signature');p.add_argument('output');p.add_argument('--mode',choices=['full','coupled'],default='full');p.add_argument('--no-rank',action='store_true');p.add_argument('--no-sym',action='store_true');a=p.parse_args();E=graph(a.signature) if ',' in a.signature else [tuple(map(int,e)) for e in a.signature.split()];C=build(E,a.mode,not a.no_rank,not a.no_sym);C.write(a.output);Path(a.output+'.keys').write_text(json.dumps([[list(k),v] for k,v in C.names.items()]));print(a.signature,a.mode,len(C.names),len(C.cl),[len(x) for x in AUT],flush=True)
