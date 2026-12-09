#!/usr/bin/env python3
"""Deterministic DIMACS encoder matching PentagonAngle78.lean.
The SAT solver is untrusted: the Lean program generates the CNF independently
from the selected good boxes and checks its proof with Std's LRAT checker.
"""
import sys
with open(sys.argv[1]) as f:
    pts=[tuple(map(int,line.split())) for line in f if line.strip()]
cs=[]
def v(i,k):return 1+i*241+k
def add(*ls):cs.append(ls)
for i in range(21):
    add(v(i,0))
    for k in range(240):add(-v(i,k+1),v(i,k))
for i in range(10):add(-v(i,120))
add(-v(10,1));add(-v(20,240))
for k in range(1,120):add(-v(1,k),v(0,k));add(-v(2,k),v(3,k))
for i in range(5):
    a,b,c,d=2*i,2*i+1,(2*i+2)%10,(2*i+3)%10
    for k in range(1,120):add(-v(a,k),-v(b,120-k))
    for p in pts:add(v(a,p[0]+1),v(b,p[1]+1),v(c,p[2]+1),v(d,p[3]+1))
for i in range(10):
    for k in range(241):
        for l in range(120):add(-v(10+i,k),-v(i,l),v(11+i,min(240,k+l)))
with open(sys.argv[2],'w') as f:
    f.write(f'p cnf {21*241} {len(cs)}\n')
    f.writelines(' '.join(map(str,c))+' 0\n' for c in cs)
print(f'{21*241} variables, {len(cs)} clauses')
