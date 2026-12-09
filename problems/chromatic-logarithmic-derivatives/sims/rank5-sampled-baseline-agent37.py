#!/usr/bin/env python3
"""Exact uncapped rank-five log-concavity/O-sequence reference intervals, d=39..50."""
import subprocess as sp
with open('baseline.txt','w') as f:
 for g in range(3,11):
  for line in sp.check_output(['./mixed-ratio','box','39','50',str(g),'49,49,0,0,0'],text=True).splitlines():
   a=line.split()
   print(int(a[2]),g-2,int(a[6])//4,(int(a[7])+3)//4,file=f)
