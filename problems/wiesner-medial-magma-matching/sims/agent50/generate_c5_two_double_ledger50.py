#!/usr/bin/env python3
from math import comb
from pathlib import Path
import sys
SELECTED=[1382,1385,1395,1401,1402,1407,1412,1417,1418,1442,1455,1456]
def comps(n,k):
 if k==1: yield (n,); return
 for x in range(n+1):
  for tail in comps(n-x,k-1): yield (x,)+tail
def main(src,dst):
 rows=[tuple(map(int,x.split())) for x in Path(src).read_text().splitlines() if x.strip()]
 assert len(rows)==1479
 selected=[];out=[];total=0
 for i,s in enumerate(rows):
  e=[x.bit_count()-1 for x in s]
  L=[sum(1 for b in range(8) if b!=z and ((s[b]>>z)&1)) for z in range(8)]
  Q=sum(comb(x,2) for x in L)
  if e[0]!=4 or L[0]!=1 or Q!=9: continue
  z=L.index(4)
  assert L.count(4)==1 and sorted(L,reverse=True)==[4,2,2,2,1,1,1,1]
  assert e==[4,1,1,1,1,2,2,2]
  dd=2<<(2*z);selected.append(i)
  for w in [0,5,6,7]:
   base=[0]*8;base[0]=1
   base[0]+=6-e[0]+1 if w==0 else 0
   if w:base[w]+=6-e[w]
   assert sum(base)<=5
   ids=[]
   for D in range(6-sum(base)):
    for extra in comps(5-D-sum(base),8):
     cost=[base[j]+extra[j] for j in range(8)]
     assert sum(cost)+D==5
     ids.append(D*6**8+sum(cost[j]*6**j for j in range(8)))
   out.append(f"{i} {dd} {w} "+" ".join(map(str,ids)));total+=len(ids)
 assert selected==SELECTED and total==144,(selected,total)
 Path(dst).write_text("\n".join(out)+"\n")
 print(f"PASS: {len(selected)} Q=9 two-double supports, {total} exact cost/deficit allocations.")
if __name__=="__main__":
 if len(sys.argv)!=3:raise SystemExit("usage: generate.py census.txt ledger.txt")
 main(*sys.argv[1:])
