#!/usr/bin/env python3
"""Exact aperiodic equality profiles for M(C38)=21/11."""
from parity_affine19 import splits,hull_excludes
out=[]
nrows=0;nsplits=0
for s in (11,22,33):
 for b in range(1,19):
  if 21*s%(11*b):continue
  d=21*s//(11*b)
  for c in range(d+1,s-2*b+2):
   if d>38-s:continue
   nrows+=1
   row=(38,b,c,s,d)
   pp=list(splits(*row));nsplits+=len(pp)
   for sp in pp:
    if not hull_excludes(row,sp):
     assert b==6 and s==22 and d==7
     out.append(sp)
assert nrows==10 and nsplits==64
assert out==[(3,3,4,4,10,12),(3,3,4,4,11,11),(3,3,4,4,12,10),(3,3,5,3,11,11),(3,3,5,4,11,11),(3,3,5,5,11,11)]
print(nrows,nsplits,len(out));print(*out,sep='\n')
