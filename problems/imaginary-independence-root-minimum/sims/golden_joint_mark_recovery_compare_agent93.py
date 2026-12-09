#!/usr/bin/env python3
"""Compare old/new marked-recovery tables; same exact state keys and demands."""
import sys
from golden_mark_recovery_model_agent93 import read_table
if len(sys.argv)!=4: raise SystemExit('usage: script CODE OLD NEW')
e=int(sys.argv[1]);old=read_table(sys.argv[2],e);new=read_table(sys.argv[3],e)
assert old.keys()==new.keys()
states=thresholds=improved=shapes=0;maxgain=0
for k,(d,c) in old.items():
    D,C=new[k];assert d==D and c.keys()==C.keys()
    gain=0
    for z,cap in c.items():
        states+=1
        for a,b in zip(cap,C[z]):
            assert 0<=b<=a
            thresholds+=1;gain+=a>b;maxgain=max(maxgain,a-b)
    improved+=gain;shapes+=gain>0
print(f'JOINT MARK COMPARISON shapes={len(old)} improved_shapes={shapes} states={states} thresholds={thresholds} improved={improved} maxgain={maxgain}')
