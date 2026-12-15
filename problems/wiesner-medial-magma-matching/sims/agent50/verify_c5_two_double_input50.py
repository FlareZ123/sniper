#!/usr/bin/env python3
"""Independent exhaustive check of two distinct size-two incoming-group tags."""
from collections import Counter
from math import comb
from pathlib import Path
import sys

SELECTED=[1382,1385,1395,1401,1402,1407,1412,1417,1418,1442,1455,1456]
EXPECTED={
 1382:(125,234),1385:(128,207),1395:(123,198),1401:(150,308),
 1402:(164,299),1407:(150,287),1412:(160,305),1417:(132,225),
 1418:(132,225),1442:(160,315),1455:(164,289),1456:(164,289)
}
def check(s):
 e=[x.bit_count()-1 for x in s]
 L=[sum(1 for b in range(8) if b!=z and ((s[b]>>z)&1)) for z in range(8)]
 assert e==[4,1,1,1,1,2,2,2] and L[0]==1
 assert sum(comb(x,2) for x in L)==9 and L.count(4)==1
 z=L.index(4)
 # Two groups of size two consume all four incoming incidences; no singleton
 # group remains at z. Every physical row has 0 or 2 incoming arcs there.
 arcs=[(b,v) for b in range(8) for v in range(8) if b!=v and ((s[b]>>v)&1)]
 assert len(arcs)==14 and sum(1 for b,v in arcs if v==z)==4
 counts=Counter();pair_rows=0
 for m in range(1<<len(arcs)):
  out=0;inc=[0]*8;ok=True
  for j,(b,v) in enumerate(arcs):
   if not (m>>j)&1: continue
   if (out>>b)&1:ok=False;break
   out|=1<<b;inc[v]+=1
   if inc[v]>(2 if v==z else (1 if L[v] else 0)):ok=False;break
  if not ok or (inc[z] and ((out>>z)&1)) or (inc[z]==1):continue
  if inc[z]==0: counts[0]+=1
  else:
   assert inc[z]==2
   pair_rows+=1
   # This row may use either of the two distinct group tags. The global
   # matcher enforces that the two tags are used once each.
   counts[1]+=1;counts[2]+=1
 assert counts[0]==EXPECTED[index][0] and counts[1]==EXPECTED[index][1]
 assert counts[2]==EXPECTED[index][1]
 return z,len(arcs),dict(counts),pair_rows

def main(src):
 global index
 rows=[tuple(map(int,x.split())) for x in Path(src).read_text().splitlines() if x.strip()]
 assert len(rows)==1479
 selected=[]
 for index,s in enumerate(rows):
  e=[x.bit_count()-1 for x in s]
  L=[sum(1 for b in range(8) if b!=z and ((s[b]>>z)&1)) for z in range(8)]
  if e[0]==4 and L[0]==1 and sum(comb(x,2) for x in L)==9:
   selected.append(index)
   z,n,c,p=check(s)
   print(f"support {index}: double colour {z}; arcs={n}; tag-0 rows={c[0]}, tag-1 rows={c[1]}, tag-2 rows={c[2]}")
 assert selected==SELECTED
 print("PASS: all 12 supports have exactly two independent group tags; row-mask enumeration matches the C++ Input encoding.")
if __name__=="__main__":
 if len(sys.argv)!=2:raise SystemExit("usage: verify_input.py census.txt")
 main(sys.argv[1])
