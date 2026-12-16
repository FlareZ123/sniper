#!/usr/bin/env python3
"""Replay the exact split-pullback refinement of the five residual masks."""
from itertools import product
from pathlib import Path
import tempfile, subprocess, re, os
U=[t+8*a for t in range(2,8) for a in range(2)]
configs=[]
for m in (23,53,86,275,277):
    free=[]
    for s in range(2):
        ix=[i for i in range(12) if (m>>i)&1==s]
        basis={};pivot=[]
        for i in ix:
            v=1|(U[i]<<1)
            while v:
                j=v.bit_length()-1
                if j in basis:v^=basis[j]
                else:basis[j]=v;pivot.append(i);break
        free.extend(i for i in ix if i not in pivot)
    for a in product(range(4),repeat=len(free)):
        off=[0]*12
        for i,x in zip(free,a):off[i]=x
        configs.append((m,tuple(off)))
assert len(configs)==320
with tempfile.TemporaryDirectory() as d:
    p=Path(d); f=p/'configs.txt'; exe=p/'split'
    f.write_text(''.join(str(m)+' '+' '.join(map(str,o))+'\n' for m,o in configs))
    subprocess.run([os.environ.get('CXX','g++'),'-O3','-std=c++17',str(Path(__file__).with_suffix('.cpp')),'-o',str(exe)],check=True)
    run=subprocess.run([str(exe),str(f)],check=True,stdout=subprocess.PIPE,text=True)
rows=[tuple(map(int,re.search(r'old=(\d+) new=(\d+),(\d+) decs=(\d+) phi=(\d+),(\d+)',l).groups())) for l in run.stdout.splitlines()]
assert len(rows)==246
sums=list(map(sum,zip(*rows)))
assert sums==[246672,214272,16200,740016,285840,454176]
print("Exact split-filter totals:",sums)
