#!/usr/bin/env python3
"""Regenerate the complete outstanding all-constant pattern inputs from A31.
Optional --run executes exact published C++ sources in a temporary directory.
The TSV records the original completed runs; compare counts independently.
"""
from pathlib import Path
from collections import Counter
from itertools import combinations
from tempfile import TemporaryDirectory
import subprocess, sys
from quotient_fiber31 import reps, packing

here = Path(__file__).resolve().parent
by = {}
for m in reps():
    H = [i for i,x in enumerate(m) if x >= 2]
    prof = ''.join(sorted((str(m[i]) for i in H), reverse=True))
    best = max(packing(m,S) for k in range(1,len(H)+1) for S in combinations(H,k))
    if best >= 18 or prof == '2' or prof in {'333','332','322'}:
        continue
    by.setdefault(prof,[]).append(''.join(map(str,m)))
assert Counter({k:len(v) for k,v in by.items()}) == {'33':28,'32':19,'22':5,'3':2,'222':25}
rows = (here / 'constant_fiber77_census.tsv').read_text().splitlines()
assert {r.split()[0] for r in rows[1:-1]} == {s for v in by.values() for s in v}
assert all(r.split()[-2:] == ['0','0'] for r in rows[1:])
assert sum(int(r.split()[2]) for r in rows[1:-1]) == 365
print('Regenerated all 79 patterns, original manifest: 365 bases, zero active covers.')
if '--run' in sys.argv:
    with TemporaryDirectory() as d:
        d=Path(d)
        for source,profiles in [('two_high77.cpp',['33','32','22']),('constant_fiber77.cpp',['3','222'])]:
            exe=d/'search'
            subprocess.run(['g++','-O3','-march=native','-std=c++17',str(here/source),'-o',str(exe)],check=True)
            for k in profiles:
                inp=d/'patterns.txt';inp.write_text('\n'.join(by[k])+'\n')
                p=subprocess.run([str(exe),str(inp)],capture_output=True,text=True,check=True)
                print(k,p.stderr.splitlines()[-1])
                assert p.stderr.splitlines()[-1].endswith('covers 0 pass 0 solutions 0') and not p.stdout
