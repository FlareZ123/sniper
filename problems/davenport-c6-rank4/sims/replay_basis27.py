#!/usr/bin/env python3
"""Exact replay of rank-(3,4,3) and two-physical-basis exclusions.
Requires Python 3, NumPy, GNU C++17 and (for formal sublemmas) Lean 4.36.0-rc2.
Run from anywhere: python3 replay_basis27.py --jobs 4 --lean /path/to/lean
A clean work directory is made automatically. All disjoint jobs must exit 0.
"""
import argparse, concurrent.futures as cf, hashlib, pathlib, subprocess as sp, sys, tempfile
from collections import Counter
S=pathlib.Path(__file__).resolve().parent
P=argparse.ArgumentParser();P.add_argument('--jobs',type=int,default=4);P.add_argument('--lean',default=None);P.add_argument('--work',type=pathlib.Path);A=P.parse_args();assert A.jobs>0
W=A.work.resolve() if A.work else pathlib.Path(tempfile.mkdtemp(prefix='basis27-'));W.mkdir(parents=True,exist_ok=True)
def call(*argv):return sp.check_output(list(map(str,argv)),cwd=W,text=True)
def compile(name):
 p=W/name;call('g++','-std=c++17','-O3',S/(name+'.cpp'),'-o',p);return p
def sha(name,expected):assert hashlib.sha256((W/name).read_bytes()).hexdigest()==expected,(name,expected)
def parallel(fn,items):
 with cf.ThreadPoolExecutor(max_workers=A.jobs) as pool:return list(pool.map(fn,items))
def stats(line,start=0,end=None):
 t=line.split()[start:end];assert len(t)%2==0;return Counter({k:int(v) for k,v in zip(t[::2],t[1::2])})
print('work',W,flush=True)
scan,second,branch,ws,we=[compile(n) for n in ('rank334_scan27','rank334_second27','rank334_branch27','walsh_basis_scan27','walsh_basis_extend27')]
print(call(sys.executable,S/'rank334_types27.py',W/'types.txt'),flush=True)
sha('types.txt','e2cc9b639e7ae7cdacace2a612c0c0001d18c6c72cb791f38f4b802eb7b5622f')
def rscan(i):
 out=W/f'rscan-{i}.txt';line=call(scan,W/'types.txt',i,out).strip();return out,stats(line,1,7)
R=parallel(rscan,range(95));c=sum((x[1] for x in R),Counter());assert c=={'tries':43821600,'passed':38569,'assignments':1094542409},c
(W/'first.txt').write_bytes(b''.join(p.read_bytes() for p,_ in R));sha('first.txt','bac3669e1a859e53ce5166f0703da36515b99a80254c5f3c65623bc972738b6f')
print(call(second,W/'types.txt',W/'first.txt',W/'second.txt'),flush=True)
sha('second.txt','3626365aba3485a06ac27ee2a79181178a03b43780ede79294d9f5ae3b0b4a78')
print(call(sys.executable,S/'rank334_canon27.py',W/'types.txt',W/'second.txt',W/'canon.txt'),flush=True)
sha('canon.txt','2b36cf71c06920d17689c5147479b4f891f972acf0e8113596e0b715db8b8040')
lines=(W/'canon.txt').read_text().splitlines();lines.sort(key=lambda x:(-int(x.split()[4]),x));(W/'sorted.txt').write_text('\n'.join(lines)+'\n')
sha('sorted.txt','130c7910907f116ca39baceb0eea781b50beaba23ba3de219ac0261333493fd9')
def extend(bounds):
 lo,hi=bounds;out=call(branch,W/'types.txt',W/'sorted.txt',lo,hi);return stats(out.splitlines()[0],2)
R=parallel(extend,[(0,1933)]+[(i,i+1) for i in range(1933,1942)]);c=sum(R,Counter());assert c=={'systems':1942,'assignments':208457534,'sym':27424323,'linear':20052175,'H':40141378,'rank3':131564,'rank4':5600,'unique':43084} and c['exact']==0,c
print('rank334 PASS',c,flush=True)
rep=call(ws).splitlines();assert rep[0]=='reps 69';bs=list(map(int,rep[1].split()));assert len(bs)==69
jobs=[(b,l,l+104) for b in bs for l in range(1,625,104)];assert len(jobs)==414
def wscan(job):
 b,l,h=job;out=W/f'walsh-{b}-{l}.txt';line=call(ws,b,l,h,out).strip();return out,stats(line,3,15)
R=parallel(wscan,jobs);c=sum((x[1] for x in R),Counter());assert c=={'pairs':14577,'triples':2809462,'final':1191870838,'prefix':1176844824,'pass':295,'assignments':6104429599},c
rows=sorted(tuple(map(int,l.split())) for p,_ in R for l in p.read_text().splitlines());assert len(rows)==len(set(rows))==295
(W/'walsh.txt').write_text(''.join(' '.join(map(str,x))+'\n' for x in rows));sha('walsh.txt','5829a0d767aa1d6cef2e7eb7e67e53b3eadf5802932561eb361ab2bd7da719b3')
out=call(we,W/'walsh.txt');print(out,flush=True);c=stats(out.splitlines()[0]);assert c=={'systems':295,'identical':1,'assignments':913974,'sym':66459,'linear':32056,'allzero':879571,'C':0,'nonzero':0,'exact':0},c
print('two basis PASS',flush=True)
if A.lean:
 for f in ('BasisPullback27.lean','WalshRows27.lean'):
  out=call(A.lean,S/f);assert 'sorryAx' not in out and 'error:' not in out;print(out,flush=True)
print('ALL EXACT REPLAYS PASS; finite census is compiled, not kernel-certified',flush=True)
