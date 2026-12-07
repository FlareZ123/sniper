#!/usr/bin/env python3
"""Regenerate every finite obligation and independently replay Lean LRAT."""
from pathlib import Path
import subprocess,sys,json,collections,argparse,os,hashlib
from concurrent.futures import ThreadPoolExecutor

ROOT=Path(__file__).resolve().parent
P=argparse.ArgumentParser();P.add_argument('--dir',default='rank3-pure-e1-replay');P.add_argument('--jobs',type=int,default=2);P.add_argument('--timeout',type=int,default=900);P.add_argument('--lean',default='lean');P.add_argument('--leanc',default='leanc');P.add_argument('--cadical',default='cadical');a=P.parse_args();out=Path(a.dir).resolve();out.mkdir(parents=True,exist_ok=True)

def call(cmd,expected=0):
    q=subprocess.run(list(map(str,cmd)),capture_output=True,text=True,cwd=ROOT)
    if q.returncode!=expected:raise RuntimeError((cmd,q.returncode,q.stdout[-3000:],q.stderr[-3000:]))
    return q.stdout

print(call([a.lean,ROOT/'Rank3Pure.lean']),end='')
print(call([a.lean,'-o',out/'CheckLRAT76.olean','--c='+str(out/'CheckLRAT76.c'),ROOT/'CheckLRAT76.lean']),end='')
call([a.leanc,'-O3','-o',out/'CheckLRAT76',out/'CheckLRAT76.c'])

def screen(rh):
    r,h=rh;p=out/f'profiles-{r}-{h}.jsonl'
    print(call([sys.executable,ROOT/'scalar.py',r,h,'--out',p]),end='',flush=True)
    counts=collections.Counter(tuple(json.loads(l)[:3]) for l in p.open())
    return [(r,h,S,m,j,p,n) for (S,m,j),n in sorted(counts.items())]
with ThreadPoolExecutor(max_workers=a.jobs) as ex:jobs=sum(ex.map(screen,[(2,1),(2,2),(3,1),(3,2),(3,3)]),[])
assert len(jobs)==31 and sum(x[-1] for x in jobs)==327035, (len(jobs),sum(x[-1] for x in jobs))

def solve(x):
    r,h,S,m,j,p,n=x;stem=out/f'r{r}-h{h}-s{S}-m{m}-j{j}'
    s=call([sys.executable,ROOT/'literal.py',r,h,S,m,j,'--profiles',p,'--dir',out,'--timeout',a.timeout,'--solver',a.cadical,'--proof'])
    assert 's UNSATISFIABLE' in s,s
    replay=call([out/'CheckLRAT76',str(stem)+'.cnf',str(stem)+'.lrat']).strip()
    assert replay.startswith('PASS '),replay
    print(stem.name,replay,flush=True)
    return (r,h,S,m,j,n,replay,hashlib.sha256(Path(str(stem)+'.cnf').read_bytes()).hexdigest(),hashlib.sha256(Path(str(stem)+'.lrat').read_bytes()).hexdigest())
with ThreadPoolExecutor(max_workers=a.jobs) as ex:rows=list(ex.map(solve,jobs))
with (out/'coverage.tsv').open('w') as f:
    f.write('r\th\tS\tm\tj\tprofiles\tLean_LRAT\tCNF_sha256\tLRAT_sha256\n')
    for r in rows:f.write('\t'.join(map(str,r))+'\n')
print('PASS: all',len(rows),'windows; exact scalar obligations and Lean-verified LRAT replay')
