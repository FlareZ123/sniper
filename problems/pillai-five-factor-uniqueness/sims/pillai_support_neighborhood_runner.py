#!/usr/bin/env python3
"""Complete support neighborhoods for the three known Pillai exceptions."""
import sys, subprocess, os
from math import prod
from itertools import combinations
BASES={'first':[3,37,43,42307,116341],'second':[17,41,127,277,4549,20323,2830433],'six':[2,13,151,34649,64783,929765438293]}
name=sys.argv[1];dist=int(sys.argv[2]);L=BASES[name];k=len(L);done=0;bad=0;hits=0
for a in range(1,min(k,dist)+1):
 for idx in combinations(range(k),a):
  mask=sum(1<<i for i in idx);ret=[p for i,p in enumerate(L) if not mask>>i&1]
  if len(ret)>=2 and (prod(2*p-1 for p in ret)+1)%prod(ret)==0:print('DELETION_HIT',name,mask,ret,flush=True);hits+=1
  if not ret:continue
  for r in range(1,dist-a+1):
   if len(ret)+r<2:continue
   if len(sys.argv)>3 and a+r!=dist:continue
   if len(sys.argv)>4 and a!=int(sys.argv[4]):continue
   print('BEGIN',name,mask,r,flush=True)
   res=subprocess.run([os.environ.get('NEIGHBOR_EXE','./neighbors'),name,str(mask),str(r)],stdout=sys.stdout,stderr=sys.stdout)
   if res.returncode!=0:print('FAILED',name,mask,r,res.returncode,flush=True);bad+=1
   else:done+=1
print('ALL_TASKS',name,dist,'complete',done,'failed',bad,'deletion_hits',hits,flush=True)
if bad or hits:sys.exit(1)
