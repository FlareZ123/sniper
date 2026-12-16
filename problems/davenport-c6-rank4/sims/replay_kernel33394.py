#!/usr/bin/env python3
"""Exact replay of the rank-(3,3,3) reconstruction and direct pair obstruction."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from collections import Counter
import subprocess,sys,hashlib,re
here=Path(__file__).resolve().parent
out=Path(sys.argv[1] if len(sys.argv)>1 else 'replay94').resolve();out.mkdir(parents=True,exist_ok=True)
for src,name in [('kernel33394.cpp','k333'),('puncture94.cpp','puncture'),('pair_obstruction94.cpp','pair')]:
    subprocess.run(['g++','-O3','-std=c++17',str(here/src),'-o',str(out/name)],check=True)
def run(cmd,name):
    with (out/(name+'.out')).open('wb') as f, (out/(name+'.log')).open('wb') as g:
        subprocess.run([str(x) for x in cmd],stdout=f,stderr=g,check=True)
    return out/(name+'.out')
co=run([out/'k333',277,0,'coinc'],'coinc')
assert 'coincident 0;' in co.read_text().splitlines()[-7] or any('total lines 108556,97182; planes 33712,20465; coincident 0;' in x for x in co.read_text().splitlines())
with ThreadPoolExecutor(4) as ex:
    files=list(ex.map(lambda t:run([out/'k333',t[1]-t[0],t[0]],f'selected-{t[0]}'),[(0,70),(70,140),(140,210),(210,277)]))
agg=Counter();ext=Counter()
for file in files:
    for line in file.read_text().splitlines():
        if line.startswith('total lines '):
            v=list(map(int,re.findall(r'\d+',line)));agg.update(dict(enumerate(v)))
        if line.startswith('extension totals '):
            ext.update(dict(enumerate(map(int,re.findall(r'\d+',line)))))
assert [agg[i] for i in range(6)]==[108556,97182,33712,20465,0,734953]
assert [ext[i] for i in range(7)]==[218498,10869698,1558252,30598,30598,30598,30596]
p=run([out/'puncture',*files],'punctured')
assert hashlib.sha256(p.read_bytes()).hexdigest()=='526f94f35058f49f485af8a88f91724841c1c2eb64417ad064fefb2e3d2c44f5'
d=run([sys.executable,here/'endpoint_domains94.py',p],'domains')
with ThreadPoolExecutor(4) as ex:
    files=list(ex.map(lambda t:run([out/'pair',d,*t],f'pair-{t[0]}'),[(0,178),(178,356),(356,534),(534,710)]))
agg=Counter()
for file in files:
    line=file.with_suffix('.log').read_text().splitlines()[-1];agg.update(dict(enumerate(map(int,re.findall(r'\d+',line)))))
assert [agg[i] for i in range(16)]==[710,21651845,710,11984,110536,690285,2762879,6373065,7927469,7350757,5927661,3785786,2016268,1010448,0,0]
print('PASS: identical 710 punctured domains; 14,349 relaxed sums; no safe length-12 prefix.')
