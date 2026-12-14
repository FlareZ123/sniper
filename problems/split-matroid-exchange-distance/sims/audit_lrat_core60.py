#!/usr/bin/env python3
"""Check every clause of the trimmed CNF is present in the audited full CNF."""
from pathlib import Path
import sys
full,core,index=map(Path,sys.argv[1:4])
a=full.read_text().splitlines();b=core.read_text().splitlines();idx=list(map(int,index.read_text().splitlines()))
h1=a[0].split();h2=b[0].split()
assert h1[:3]==h2[:3] and h1[:2]==['p','cnf']
assert int(h1[3])==len(a)-1 and int(h2[3])==len(b)-1==len(idx)
assert len(set(idx))==len(idx) and all(1<=i<len(a) for i in idx)
assert all(b[j+1]==a[i] for j,i in enumerate(idx))
print('PASS: core CNF is an exact clause subset of audited full CNF')
