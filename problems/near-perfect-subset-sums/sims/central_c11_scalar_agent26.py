#!/usr/bin/env python3
"""Build and independently check the complete C11 scalar coefficient census."""
from pathlib import Path
from math import comb
from tempfile import TemporaryDirectory
import subprocess, os

def count(lo, hi):
    S=64-10*lo-hi
    cap=hi-lo
    if S<0 or S>9*cap:return 0
    return sum((-1)**k*comb(9,k)*comb(S-k*(cap+1)+8,8)
               for k in range(min(9,S//(cap+1))+1))

expected=[(10367402167,1288072,0,0),(2193855834,272763,0,0),
          (335173928,41476,0,0),(31048318,3801,0,0),
          (1204563,132,0,0),(6904,6904,6904,6904)]
assert comb(64,32)==1832624140942590534
assert 33*8052**2 < 2**31
assert (comb(19,10)+11*(comb(9,5)+4*3+4))//110==854
profiles=set()
with TemporaryDirectory() as td:
    exe=Path(td)/"scalar"
    src=Path(__file__).with_suffix(".cpp")
    subprocess.run(["g++","-O3","-mavx2","-fopenmp","-std=c++17",str(src),"-o",str(exe)],check=True)
    env=dict(os.environ);env.setdefault("OMP_NUM_THREADS","4")
    for lo,ex in enumerate(expected):
        rows={}
        output=subprocess.check_output([str(exe),str(lo),str(lo+1),"64"],text=True,env=env)
        for line in output.splitlines():
            p=line.split()
            if p[0]=="job":
                l,h,leaves,f1,f2,exact,orbit_count=map(int,p[1:])
                assert l==lo and h not in rows
                assert leaves==count(lo,h),(lo,h,leaves,count(lo,h))
                rows[h]=(leaves,f1,f2,exact)
            elif p[0]=="profile":
                c=tuple(map(int,p[1:]))
                assert min(c)==5 and sum(c)==64 and len(c)==11
                profiles.add(c)
            else:raise AssertionError(line)
        assert set(rows)==set(range(lo+1,65))
        total=tuple(map(sum,zip(*rows.values())))
        assert total==ex,(lo,total,ex)
        print(lo,total,flush=True)
assert len(profiles)==854
print("PASS: all 12,928,691,714 normalized vectors, 854 exact affine orbits")
