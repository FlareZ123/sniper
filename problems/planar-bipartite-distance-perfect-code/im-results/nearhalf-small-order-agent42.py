#!/usr/bin/env python3
"""Replay the small-order arithmetic table and connected mixed six-T exclusion."""
from collections import Counter
from pathlib import Path
import runpy

cases=[]
for t in range(6,13,2):
    for q in range(0,t+1,2):
        p=t-q
        for l in range(p+q//2+1):
            if (p-l)%3 or t+l+q//2>12:
                continue
            for F in range(0,29,3):
                y1=(F+p-l)//3
                y2=(F+3*l-3*q//2)//3
                if min(y1,y2)<0:
                    continue
                N=t+p+2*q+2*l+F+y1+y2
                if N>28:
                    continue
                if (q in (0,2) and p%4) or (p,q)==(2,4):
                    continue
                if (p,q)==(4,2) and (l!=4 or F<3):
                    continue
                cases.append((p,q,l,F,y1,y2,N))
assert cases==[(0,6,3,3,0,1,28),(8,0,2,0,2,2,24),
               (4,4,1,3,2,0,27),(12,0,0,0,4,0,28)]
print("small-order arithmetic residuals:",cases)

g=runpy.run_path(str(Path(__file__).with_name("nearhalf-four-branch-agent42.py")))
T=g["TYPES"]
sk=[x for x in g["skeletons"](6) if sum(T[i][1] for i in x[0])==2]
assert len(sk)==48
assert not g["testcounts"](sk,Counter(lengths=384,secondflux=26112,fluxbudget=336))
print("PASS: all 48 connected mixed six-T configurations excluded")
