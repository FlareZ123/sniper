#!/usr/bin/env python3
"""Generate the exact Agent 4 energy table, and certify a matching radius-two LP primal."""
import runpy
from collections import Counter
from pathlib import Path
import sys
a=runpy.run_path(str(Path(__file__).with_name("hex19-certificate-agent4.py")))
P=a["POINTS"]; I=a["INDEX"]; PS=set(P); energy=a["energy"]; local=a["LOCAL"]
shift=a["shift"]; support=a["support"]; mask=a["mask"]; transforms=a["transforms"]
# Probabilities of these eight dihedral orbits, with a uniform group element.
reps=[1281,5140,6664,9232,20546,22533,68097,68106]
mass=[6,6,3,2,6,6,1,3]
assert sum(mass)==33
for d in a["DIRECTIONS"]:
    A=sorted(PS & shift(PS,d)); aa=Counter(); bb=Counter(); assert len(A)==14
    for m,w in zip(reps,mass):
        for s in transforms(support(m)):
            z=mask(s); assert all(z&c for c in local) and energy[z]==0
            aa[tuple(int(v in s) for v in A)]+=w
            bb[tuple(int((x-d[0],y-d[1]) in s) for x,y in A)]+=w
    assert aa==bb
assert sum(w*((m>>I[0,0])&1) for m,w in zip(reps,mass))==7
print("PASS: exact dihedral radius-two primal 7/33, all six overlap marginals agree")
with open(sys.argv[1] if len(sys.argv)>1 else "energy.txt","w") as f:
    print(19,file=f)
    for m,e in enumerate(energy):
        if all(m&c for c in local):print(m,e,file=f)
