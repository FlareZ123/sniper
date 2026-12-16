#!/usr/bin/env python3
"""Complete the six finite q2p-finite3.cpp survivors by exact parity splits."""
import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location('parity',Path(__file__).with_name('composite-parity3.py'))
parity=importlib.util.module_from_spec(spec); spec.loader.exec_module(parity)
splits,inverse_excludes=parity.splits,parity.inverse_excludes
import sys
rows=[tuple(map(int,l.split()[1:])) for l in sys.stdin if l.startswith('ROW ')]
assert rows==[(254,64,51,179,42,1),(262,65,55,185,44,1),
 (274,68,58,194,46,1),(278,70,56,196,46,1),
 (298,74,63,211,50,1),(334,84,66,235,55,2)],rows
total=0
for q,b,c,s,t,e in rows:
 for split in splits(q,b,c,s,t):
  total+=1
  assert inverse_excludes(q//2,split,t),(q,b,c,s,t,e,split)
assert total==42,total
print('6 scalar profiles; 42 parity splits; 0 inverse survivors')
