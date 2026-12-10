#!/usr/bin/env python3
"""Replay the nonbasis rank-four cross-frame label classification."""
import collections
import hashlib
import pathlib
import subprocess
import sys

here = pathlib.Path(__file__).resolve().parent
def run(*args):
    subprocess.run(args, cwd=here, check=True)

for name, exe in [('TernaryCross12.cpp','ternary12'), ('QuaternaryCross12.cpp','quat12'),
                  ('PlaneFour12.cpp','plane4')]:
    run('g++','-O3','-std=c++17',name,'-o',exe)
run('./ternary12')
n = int(sys.argv[1]) if len(sys.argv)>1 else 4
assert n >= 1
jobs = [subprocess.Popen(['./quat12',str(j),str(n)],cwd=here) for j in range(n)]
for p in jobs:
    if p.wait() != 0:
        raise RuntimeError('quaternary shard failed')
run('./plane4')
files = [here/f'rank4_cross_labels_{j}.tsv' for j in range(n)] + [here/'rank4_plane_labels.tsv']
keys = set(tuple(map(int,line.split())) for path in files for line in path.read_text().splitlines())
assert all(len(k)==12 for k in keys)
counts=collections.Counter(sum(len(set(k[i:i+4]))==2 for i in (0,4,8)) for k in keys)
assert counts == {0:710,1:256,2:144,3:22}, counts
out=''.join(' '.join(map(str,k))+'\n' for k in sorted(keys))
digest=hashlib.sha256(out.encode()).hexdigest()
assert digest=='0f9f8c7a334ab896e05860a85c4bb07d22dae319ecc6539a09ed265d599bdb0c', digest
(here/'rank4_all_nobasis.tsv').write_text(out)
print('canonical labels:',len(keys),'double strata:',dict(sorted(counts.items())),'SHA256',digest)
