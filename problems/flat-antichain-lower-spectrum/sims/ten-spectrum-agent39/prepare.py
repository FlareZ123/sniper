#!/usr/bin/env python3
# Run after links and cover. Generate all local-degree DP inputs for stages 4.
from profiles import *
keys=set()
for m in (58,59):
 for mask in map(int,(BASE/'links.txt').read_text().split()):
  deg=[sum(bool(mask>>j&1) for j,p in enumerate(P) if x in p) for x in range(9)]
  for _,a,b,bv,*_ in profiles(mask,m,m,2):
   keys.add((m,mask.bit_count(),a,b,bv,*sorted(deg)))
for key in sorted(keys):print(*key)
