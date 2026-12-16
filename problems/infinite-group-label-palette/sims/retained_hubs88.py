#!/usr/bin/env python3
"""All-order retained one-/two-hub network lower closure.
Run in a scratch directory with this sims directory on PYTHONPATH.
  python /path/to/sims/retained_hubs88.py /path/to/bounded_width2_d5.json
"""
from collections import defaultdict, Counter
from itertools import product
from pathlib import Path
import sys
import bounded_width2 as low
from marked_ports88 import export

# A high-low network relation is unary at its low boundary. Low-low
# networks and low rooted decorations remain unmarked; no hub eliminated.
def run(M,cert,stub,t):
 R,B,N,P=cert
 R0=[(h,f) for (h,s),L in R.items() for f in L]
 A0=[M.D]+[(h,k,a) for H in (N,P) for (h,k),L in H.items() for a in L]
 # Elimination factored transfer from high-low mask at junction to low
 # outer boundary. Enumerate once, then apply to each high-low row.
 trans=defaultdict(set)
 for h in range(1,6):
  for F,A in product(R0,A0):
   if h+F[0]+A[0]>5:continue
   J=M.junction(F,h,A[0]); trans[h,A[1]].add(M.comp(J,A[2]))
 def series(F,j):
  h,f=F;out=0
  for i in low.bits(f):out|=j[i]
  return out
 # D actual direct hub edge, N no direct (nonempty internal vertices),
 # P direct plus internal. The reduced graph is simple: N+N -> N,
 # D/P+N -> P. Disallow D+P, D+D, P+P.
 H={'D':defaultdict(set),'N':defaultdict(set),'P':defaultdict(set)}
 H['D'][1].add(stub)
 def put(typ,h,f):
  L=H[typ][h]
  if any(not(g&~f) for g in L):return False
  for g in list(L):
   if not(f&~g):L.remove(g)
  L.add(f);return True
 def flat(typ):return [(h,f) for h,L in H[typ].items() for f in L]
 def ops(put):
  rows={typ:flat(typ) for typ in H};counts=Counter();change=False
  for typ in H:
   for h,f in rows[typ]:
    for k in range(1,6):
     for J in trans[h,k]:
      change|=put('N',k,series((h,f),J));counts['series']+=1
    for F in R0:
     if h+F[0]<=5:
      assert M.accept(M.combine((h,f),F)),('close reject',t,typ,h,hex(f),F)
      counts['close']+=1
  for typ in H:
   for (h,f),(k,g) in product(rows[typ],rows['N']):
    if h+k<=5:
     d,b=M.combine((h,f),(k,g));change|=put('N' if typ=='N' else 'P',d,b);counts['parallel']+=1
  return change,counts
 for step in range(100):
  changed,counts=ops(put)
  if not changed:break
 else:raise RuntimeError('round limit')
 assert any(not(g&~stub) for g in H['D'][1])
 def verify(typ,h,f):
  assert any(not(g&~f) for g in H[typ][h]);return False
 _,counts=ops(verify)
 print('PASS',t,'D/N/P',[len(flat(x)) for x in H],counts,'total',sum(counts.values()),flush=True)
 return H,sum(counts.values())

def check(M,cert,stubs):
 R0=[(h,f) for (h,s),L in cert[0].items() for f in L]
 # Exact odd z=-2 or 4, parity 0 or 1; both even parameters.
 T=(0,3,6,9,12,15,1,4,7,10,13,16,2,5,8,11,14,17)
 H={};n=0
 for t in T:
  H[t],k=run(M,cert,stubs[t],t);n+=k
 def rows(t):return [(h,f) for X in H[t].values() for h,L in X.items() for f in L]
 count=cases=0
 # Simultaneous cyclic rotation normalizes first marker to zero. Only
 # distinct markers and common even t are required for shared components.
 for a in T[:6]:
  for b in T[6:]:
   if a in (12,15) and b in (13,14,16,17) and (a-12)//3!=(b-12)//3:continue
   cases+=1
   for x,y,z in product(rows(a),rows(b),R0):
    if x[0]+y[0]+z[0]>5:continue
    count+=1
    assert M.accept(M.combine(M.combine(x,y),z)),('two-hub reject',a,b,x,y,z)
 print('PASS all retained-hub closure',n,'distinct type pairs',cases,'junction checks',count,flush=True)

if __name__=='__main__':
 M=low.Model(5);p=Path(sys.argv[1] if len(sys.argv)>1 else 'bounded_width2_d5.json')
 if not p.exists():low.save(low.Search(M).run(),str(p))
 cert=low.load(str(p));low.verify(M,cert)
 stubs=export(M,cert,'retained_hubs_model88.txt');check(M,cert,stubs)
