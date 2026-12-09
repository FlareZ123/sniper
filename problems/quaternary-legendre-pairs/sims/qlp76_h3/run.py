"""Run from this directory after compiling exact.cpp with C++17."""
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path
import argparse
import os
import subprocess
import sys

ap = argparse.ArgumentParser()
ap.add_argument('--workers', type=int, default=1)
args = ap.parse_args()
with open('profiles.txt', 'w') as f:
    subprocess.run([sys.executable, 'profiles.py'], stdout=f, check=True)
p = [tuple(map(int, x.split())) for x in open('profiles.txt')]
keys = [{}, {}]
for s in (0, 1):
    for i, v in enumerate(p):
        keys[s].setdefault(v[s*8:(s+1)*8], i)
Path('candidates').mkdir(exist_ok=True)
Path('exactlogs').mkdir(exist_ok=True)
jobs = [(s, i, 'AB'[s]+str(i)) for s in (0, 1) for i in keys[s].values()]

def run(job):
    s, i, label = job
    out = Path('candidates')/(label+'.bin')
    tmp = out.with_suffix('.tmp')
    with open('exactlogs/'+label+'.log', 'w') as log:
        subprocess.run(['./exact', 'gen', 'profiles.txt', str(i), str(s), str(tmp)],
                       stdout=log, stderr=log, check=True)
    os.replace(tmp, out)
    return label+' done'

with ThreadPoolExecutor(max_workers=args.workers) as pool:
    for f in as_completed([pool.submit(run, j) for j in jobs]):
        print(f.result(), flush=True)
for i, v in enumerate(p):
    a, b = keys[0][v[:8]], keys[1][v[8:]]
    with open(f'exactlogs/match{i}.log', 'w') as log:
        subprocess.run(['./exact', 'match', 'profiles.txt', str(i),
                        f'candidates/A{a}.bin', f'candidates/B{b}.bin'],
                       stdout=log, stderr=log, check=True)
    print('match', i, flush=True)
