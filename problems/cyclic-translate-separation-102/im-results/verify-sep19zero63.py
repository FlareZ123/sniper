#!/usr/bin/env python3
"""Check the exact 38-row zero-free root manifest or replay the compiled solver."""
import csv, pathlib, re, subprocess, sys
A={0,1,4,43,54,71,74,85,98,100}
B={0,2,10,22,34,40,47,55,66,89}
roots=[(102*i,102*j+d) for i in range(2) for j in range(i,2)
       for d in range(1 if i==j else 0,52 if i==j else 102)
       if len((A,B)[i]&{(x+d)%102 for x in (A,B)[j]})==2]
assert len(roots)==38
p=pathlib.Path(__file__).with_name('sep19zero63.csv')
expected={}
with p.open() as f:
 for row in csv.DictReader(f):
  i,a,b,n=map(int,(row['root'],row['a'],row['b'],row['nodes']))
  assert i not in expected and (a,b)==roots[i] and n>0
  expected[i]=n
assert set(expected)==set(range(38)) and sum(expected.values())==35009893
print('MANIFEST_OK',len(roots),sum(expected.values()))
if len(sys.argv)>1:
 rows={}
 for line in subprocess.check_output([sys.argv[1],'0','0','38'],text=True).splitlines():
  m=re.fullmatch(r'END root=(\d+) sets=(\d+),(\d+) sat=0 capped=0 nodes=(\d+) sec=.*',line)
  assert m,line
  i,a,b,n=map(int,m.groups());assert i not in rows and (a,b)==roots[i]
  rows[i]=n
 assert rows==expected
 print('EXACT_REPLAY_OK',len(rows),sum(rows.values()))
