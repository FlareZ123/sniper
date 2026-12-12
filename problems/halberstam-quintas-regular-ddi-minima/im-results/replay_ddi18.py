#!/usr/bin/env python3
"""Replay the complete canonical-pair census; no timeout is treated as exclusion."""
import csv, itertools, pathlib, re, subprocess, concurrent.futures, sys
P = pathlib.Path(__file__).resolve().parent
pairs = list(itertools.combinations(range(5), 2))
idx = {p: i for i, p in enumerate(pairs)}
perms = list(itertools.permutations(range(5)))
bases = []
for m in range(1024):
    edges = [p for k,p in enumerate(pairs) if m>>k&1]
    if max(sum(i in p for p in edges) for i in range(5)) >= 4:
        continue
    if any(sum(1<<idx[tuple(sorted((p[i],p[j])))] for i,j in edges)<m for p in perms):
        continue
    bases.append((m,20-2*len(edges)))
assert [m for m,d in bases] == [0,1,3,7,19,20,21,23,28,29,54,55,58,59,62,126,183,184,185,187,220,221,254]
expected = {(a,b): (bases[a][0],bases[b][0]) for a,b in itertools.combinations_with_replacement(range(len(bases)),2) if 0<=30-bases[a][1]-bases[b][1]<=30}
data = list(csv.DictReader((P/'ddi18-census.csv').open()))
rows = {(int(x['side_a']),int(x['side_b'])): (int(x['mask_a']),int(x['mask_b']),int(x['completed_graphs'])) for x in data}
assert len(rows)==len(data)==len(expected)==253 and set(rows)==set(expected)
assert all(rows[k][:2]==v for k,v in expected.items())
assert sum(x[2] for x in rows.values())==993389838
subprocess.run(['g++','-O3','-march=native','-std=c++17',str(P/'ddi18exact.cpp'),'-o',str(P/'ddi18exact')],check=True)
def run(a):
    s=subprocess.run([str(P/'ddi18exact'),'18',str(a),str(a+1)],capture_output=True,text=True,check=True)
    assert 'WITNESS' not in s.stdout and re.search(r'ddi=0\s*$',s.stdout), s.stdout
    got={}
    for line in s.stderr.splitlines():
        m=re.fullmatch(r'n18 pair (\d+) (\d+) leaves (\d+) total (\d+) nodes (\d+)',line)
        if m:
            i,j,l,_,_=map(int,m.groups()); assert (i,j) not in got
            got[i,j]=l
    assert got=={k:v[2] for k,v in rows.items() if k[0]==a}, (a,got)
    print('PASS side',a,sum(got.values()),flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=int(sys.argv[1]) if len(sys.argv)>1 else 4) as e:
    list(e.map(run,range(23)))
print('PASS all 253 pairs; 993389838 completed labeled graphs; no DDI')
