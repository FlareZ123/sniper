"""Replay both exact obstructions: Python 3 and a GNU C++17 compiler."""
from pathlib import Path
from collections import defaultdict
from itertools import combinations
import os
import runpy
import subprocess
import tempfile

root=Path(__file__).resolve().parent
zero=runpy.run_path(str(root/'binary-seven-s5-ten-zero-agent33.py'))
A,B,I,H,US,span=(zero[k] for k in ('A','B','I','H','US','span'))
# Check the compact C++ enumeration of local type kernels agrees exactly
# with the exhaustive subspace/low-projection census in the moment checker.
compact={span((a,b,c)) for a in A for b,c in combinations(B,2) if b^c!=I}
exhaustive=set()
for U in US:
    left=set(H); counts=[]
    while left:
        t=min(left); C={t^u for u in U};left-=C
        counts.append(32-10*len(C.intersection(A))-6*len(C.intersection(B)))
    if sorted(counts)==[4,4,12,12]:exhaustive.add(U)
assert compact==exhaustive and len(compact)==24
for U in compact:
    assert I not in U
    # Translation by I exchanges the two heavy-heavy bins and the two mixed bins.
    for t in H:
        C={t^u for u in U}; D={s^I for s in C}
        assert C!=D
        assert len(C.intersection(A))==len(D.intersection(A))
        assert len(C.intersection(B))==len(D.intersection(B))

expected={
    (5,4):[35,4236504,36750,2951104,1236872,3576,8202,0,0],
    (5,5):[7,3850,3675,175,0,0,0,0,0],
    (7,4):[30,3485208,31500,2434752,1016616,0,2340,0,0],
    (7,5):[175,91945,91875,70,0,0,0,0,0],
}
counts=defaultdict(lambda:[0]*9)
with tempfile.TemporaryDirectory() as td:
    exe=Path(td)/'packing'
    pat=Path(td)/'patterns.txt'
    pat.write_text('\n'.join(' '.join(map(str,(*t,r,n))) for t,r,n in zero['patterns']())+'\n')
    subprocess.run([os.environ.get('CXX','g++'),'-O3','-std=c++17',
                    str(root/'binary-seven-s5-ten-packing-agent33.cpp'),'-o',str(exe)],check=True)
    proc=subprocess.Popen([str(exe),str(pat)],stdout=subprocess.PIPE,text=True)
    for line in proc.stdout:
        if not line or not line[0].isdigit():continue
        row=line.split();i,r,n=map(int,row[:3])
        data=dict(zip(row[6::2],row[7::2]))
        a=[1]+[int(data[k]) for k in ('leaves','common','lowfail','fixed','offsetfail','correlatedfail','survive','dsurvive')]
        assert sum(a[2:8])==a[1]
        for j,v in enumerate(a):counts[n,r][j]+=v
        print(line,end='',flush=True)
    assert proc.wait()==0
assert dict(counts)==expected,(dict(counts),expected)
for k,v in sorted(counts.items()):print(k,*v)
print('PASS: all nonconstant 6/10 patterns excluded.')
