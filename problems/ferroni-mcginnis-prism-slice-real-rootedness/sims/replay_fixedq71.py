"""Reproduce or validate the complete fixed-q clipped-prism certificates.
Run from any directory: python replay_fixedq71.py Q WORKDIR [--validate-only]
Validation checks the tail, every k's universe count by independent partition
DP, the exact residual hash and rows, and contiguous exact-checker coverage.
The --validate-only mode audits existing logs; it does not rerun mathematics.
"""
import argparse
import concurrent.futures
import hashlib
from pathlib import Path
import re
import subprocess
import sys

# q: k0, split k, tail cells, tail ceiling, finite profiles, direct profiles,
# group trials, terminal cells, residual SHA256, degrees, DP, Sturm samples,
# exact sign acceptances, fallback count. Shard group caches reset at split.
CASES={
  15:(42,38,1447,749457,1438477,147209,6175,50806,
      '5ff94ac5d402b5a51d988e71c194a36b7c215c1cc278adea9b6765f711aeb8ad',
      3857436,32610,1160,147209,0),
  16:(44,39,1797,749984,2127866,242999,7231,56376,
      '2f4f415b55946e0da747e2ea56894be9e8eb99a972267b753c5111119fef6e27',
      6788895,56986,1914,242999,0),
  17:(47,42,1839,749980,3766192,375117,8602,67506,
      '032513738c63c31a4da5d1ca0c12239b39dae49bf6903732d53758dfaf75637e',
      11141071,93145,2954,375117,0),
  18:(50,45,1869,749968,6547101,587794,10158,76342,
      '81594466ff1b4220f32247a3359b16726f6630de7c70131bb77c70a1ca83235d',
      18411017,153932,4629,587794,0),
  19:(53,48,1907,749891,11196486,887152,11855,89507,
      '8bbb400b9818db7547e68ecd9c0ffea3009d6d2d78dad80f38a88bec0e712783',
      29362234,244441,6986,887152,0),
}

def check(ok,msg):
    if not ok: raise RuntimeError(msg)

def partition_counts(k0):
    p=[0]*k0;p[0]=1
    for a in range(1,k0):
        for n in range(a,k0):p[n]+=p[n-a]
    # Sum p(0)..p(k), excluding only the single active part k.
    return {k:sum(p[:k+1])-1 for k in range(1,k0)}

def one_line(path,pattern):
    rows=[m for s in path.read_text().splitlines() if (m:=re.fullmatch(pattern,s))]
    check(len(rows)==1,f'{path}: expected exactly one matching line')
    return rows[0]

def validate(q,w):
    k0,split,tc,ceil,total,res,groups,cells,digest,degs,dp,sturm,signs,fall=CASES[q]
    tail=one_line(w/f'tail{q}.log',r'TAIL PASS (\d+) (\d+) groups (\d+) cells (\d+) max ceil/1000000 (\d+)')
    check(tuple(map(int,tail.groups()))==(q,k0,2*k0,tc,ceil),'tail summary mismatch')
    counts=partition_counts(k0)
    check(sum(counts.values())==total,'independent universe count mismatch')
    aggregates=[0]*4
    all_direct={}
    for first,last in [(1,split),(split,k0)]:
        log=w/f'groups{q}_{first}_{last}.log'
        m=one_line(log,r'GROUP SUMMARY (\d+) (\d+) (\d+) (\d+) (\d+) (\d+)')
        vals=list(map(int,m.groups()))
        check(vals[:2]==[q,k0],'group summary q/k0 mismatch')
        check(vals[2]==sum(counts[k] for k in range(first,last)),'group shard universe mismatch')
        for j,v in enumerate(vals[2:]):aggregates[j]+=v
        observed={};running=0;ng=0
        for line in log.read_text().splitlines():
            m=re.fullmatch(r'q (\d+) k (\d+) profiles (\d+) direct (\d+) groups (\d+) total (\d+)',line)
            if not m:continue
            qq,k,univ,d,g,rt=map(int,m.groups())
            check(qq==q and first<=k<last and k not in observed and univ==counts[k],f'bad universe row {line}')
            observed[k]=d;running+=d;ng+=g
            check(running==rt and 0<=d<=univ,'bad running residual count')
        check(set(observed)==set(range(first,last)) and running==vals[3] and ng==vals[4],'group k coverage mismatch')
        all_direct.update(observed)
    check(aggregates==[total,res,groups,cells],f'aggregate group mismatch: {aggregates}')
    # Verify both the exact pinned file identity and profile-wise counts.
    p=w/f'residual{q}_complete.txt';h=hashlib.sha256();seen={};n=0;prior=None
    with p.open('rb') as f:
        for raw in f:
            h.update(raw);v=list(map(int,raw.split()));check(len(v)>=2,'malformed residual')
            k,r,*a=v
            check(k in counts and r==len(a) and all(0<x<k for x in a) and a==sorted(a) and sum(a)<=k,'invalid residual profile')
            key=(k,sum(a),tuple(a))
            check(prior is None or prior<key,'duplicate or out-of-order residual')
            prior=key;seen[k]=seen.get(k,0)+1;n+=1
    check(n==res and h.hexdigest()==digest,'residual count or SHA256 mismatch')
    check(all(seen.get(k,0)==v for k,v in all_direct.items()),'per-k residual count mismatch')
    logs=sorted(w.glob(f'check{q}_*.log'))
    spans=[];sums={key:0 for key in ('profiles','degrees','independent_dp_values','sturm_samples','sign_certificates','sturm_fallback')}
    for log in logs:
        m=one_line(log,r'PASS q=(\d+) expected=(\d+) start=(\d+) stop=(\d+) profiles=(\d+) degrees=(\d+) independent_dp_values=(\d+) sturm_samples=(\d+) sign_certificates=(\d+) sturm_fallback=(\d+) seconds=([0-9.eE+\-]+)')
        a=list(map(int,m.groups()[:10]));qq,nn,start,stop,num,dd,di,ss,sg,fb=a
        check(qq==q and nn==res and 0<=start<stop<=res and num==stop-start and sg+fb==num,'checker shard invalid')
        spans.append((start,stop))
        for key,v in zip(sums,(num,dd,di,ss,sg,fb)):sums[key]+=v
    prev=0
    for start,stop in sorted(spans):
        check(start==prev,'checker shards overlap or have gap');prev=stop
    check(prev==res,'checker shards do not cover residual')
    check(list(sums.values())==[res,degs,dp,sturm,signs,fall],f'checker aggregate mismatch: {sums}')
    print(f'VALIDATED q={q} total={total} residual={res} sha256={digest} {sums}',flush=True)

def run(cmd,log,w):
    with log.open('w') as f:subprocess.run(cmd,cwd=w,stdout=f,stderr=subprocess.STDOUT,check=True)

def replay(q,w):
    k0,split,*_=CASES[q];res=CASES[q][5]
    src=Path(__file__).resolve().parent
    tail_module='prism_appell_sharp71' if q>=20 else 'prism_fixedq_cert32'
    tail_code=f'import sys;sys.path.insert(0,{str(src)!r});from {tail_module} import tail;assert tail({q},{k0})'
    run([sys.executable,'-c',tail_code],w/f'tail{q}.log',w)
    with concurrent.futures.ThreadPoolExecutor(2) as pool:
        jobs=[pool.submit(run,[sys.executable,'-c',f'import sys;sys.path.insert(0,{str(src)!r});from prism_fixedq_groups32 import run;run({q},{k0},{a},{b})'],w/f'groups{q}_{a}_{b}.log',w) for a,b in [(1,split),(split,k0)]]
        for job in jobs:job.result()
    with (w/f'residual{q}_complete.txt').open('wb') as out:
        for a,b in [(1,split),(split,k0)]:out.write((w/f'residual{q}_{a}_{b}.txt').read_bytes())
    exe=w/'prism_fixedq_sign71';subprocess.run(['g++','-std=c++17','-O3',str(src/'prism_fixedq_sign71.cpp'),'-lgmpxx','-lgmp','-o',str(exe)],check=True)
    # Check the residual hash before launching expensive shards.
    check(hashlib.sha256((w/f'residual{q}_complete.txt').read_bytes()).hexdigest()==CASES[q][8],'residual hash mismatch before checker')
    for p in w.glob(f'check{q}_*.log'):p.unlink()
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        jobs=[pool.submit(run,[str(exe),str(q),f'residual{q}_complete.txt',str(res),str(i*res//4),str((i+1)*res//4)],w/f'check{q}_{i}.log',w) for i in range(4)]
        for job in jobs:job.result()
    validate(q,w)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('q',type=int,choices=CASES);ap.add_argument('workdir',type=Path);ap.add_argument('--validate-only',action='store_true');a=ap.parse_args()
    w=a.workdir.resolve();w.mkdir(parents=True,exist_ok=True)
    if a.validate_only:validate(a.q,w)
    else:replay(a.q,w)
