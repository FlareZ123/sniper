#!/usr/bin/env python3
"""Read candidate adjacency strings from the C++ scan; enumerate all residual port pairings."""
import importlib.util
from pathlib import Path
import hashlib,sys
spec=importlib.util.spec_from_file_location('hex_lobes',Path(__file__).with_name('hexagon-bridge-lobes-agent25.py'))
h=importlib.util.module_from_spec(spec);spec.loader.exec_module(h)
n=int(sys.argv[1]);seen=set();count=bad=0;mn=3*n;H=hashlib.sha256()
for l in sys.stdin:
    row=l.strip();assert len(row)==n*(n-1)//2
    A=[[0]*n for _ in range(n)];p=iter(map(int,row))
    for i in range(n):
        for j in range(i+1,n):A[i][j]=A[j][i]=next(p)
    assert [sum(a)for a in A]==[2]+[3]*(n-1)
    assert h.fc(A)
    key=h.canon(A)
    if key in seen:continue
    seen.add(key);count+=1
    for J,O in h.instances(h.tograph(A)):
        bad+=1;s,nd=h.solve(n,J,O);assert s is not None
        mn=min(mn,len(s));H.update(repr((n,J,O,s)).encode())
print(n,count,bad,mn if bad else None,H.hexdigest())
