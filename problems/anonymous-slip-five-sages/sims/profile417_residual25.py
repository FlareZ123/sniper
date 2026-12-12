#!/usr/bin/env python3
"""Seven exact word slices of the single profile-417 rotation residual."""
import argparse,hashlib,json,re,subprocess,time
from pathlib import Path
from itertools import permutations
import pair_anchor25 as p
from star_cycle25 import local_types,overlap_cuts,star_paths
T=90
assert p.NEIGHBORS[17]==T
V=p.base.SV[0]
shared=sorted(set(V)&set(p.base.SV[T]));assert len(shared)==1
WORDS=sorted(w for w in set(permutations((0,0,1,2,2))) if w<=w[::-1] and all(w[V.index(v)]==0 for v in shared))
assert len(WORDS)==7
def make(out,i,mode):
    p.make(out,17,21)
    ls=out.read_text().splitlines();_,_,n,k=ls[0].split();n,k=int(n),int(k)
    q=p.base.CNF();q.n=n;q.cl=[tuple(map(int,l.split()[:-1])) for l in ls[1:]]
    q.x=lambda v,c:3*v+c+1
    q.Z={s:{h:301+10*s+j for j,h in enumerate(p.H)} for s in range(120)}
    D=[7]*100
    for v,c in zip(V,WORDS[i]):q.add(q.x(v,c));D[v]=1<<c
    if mode=='star':
        ds,A=local_types(q,D)
        overlap_cuts(q,ds,A)
        star_paths(q,D,A)
    q.write(out)
    print('WORD_SLICE',i,''.join(map(str,WORDS[i])),mode,q.n,len(q.cl),flush=True)
def run(a):
    a.out.mkdir(parents=True,exist_ok=True)
    f=a.out/'profile417-word.cnf';l=f.with_suffix('.lrat');log=f.with_suffix('.log')
    make(f,a.word,a.mode);start=time.monotonic()
    try:
        with log.open('wb') as g:r=subprocess.run([a.cadical,'--lrat','--binary',str(f),str(l)],stdout=g,stderr=subprocess.STDOUT,timeout=a.seconds)
    except subprocess.TimeoutExpired:r=None
    if r is not None and r.returncode==10:
        lits={int(x) for line in log.read_text().splitlines() if line.startswith('v ') for x in line.split()[1:]}
        w=''.join(str(next(c for c in range(3) if 3*v+c+1 in lits)) for v in range(100))
        p.validate(w);print('VERIFIED_WITNESS',w,flush=True);return
    if r is None or r.returncode!=20:print('UNKNOWN',a.word,flush=True);return
    c=subprocess.run([a.checker,str(f),str(l)],capture_output=True,text=True,timeout=600)
    assert c.returncode==0 and 'PASS' in c.stdout,c.stdout+c.stderr
    sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
    z=dict(profile=417,shard=17,neighbor=T,word=a.word,anchor_word=''.join(map(str,WORDS[a.word])),mode=a.mode,cnf_sha256=sha(f),lrat_sha256=sha(l),actions=int(re.search(r'actions=(\d+)',c.stdout).group(1)))
    (a.out/'receipt.json').write_text(json.dumps(z)+'\n');print('RECEIPT '+json.dumps(z,separators=(',',':')),flush=True)
    print('SECONDS',round(time.monotonic()-start,1),flush=True);f.unlink();l.unlink()
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--out',type=Path,required=True);a.add_argument('--word',type=int,required=True);a.add_argument('--mode',choices=['base','star'],default='star');a.add_argument('--seconds',type=int,default=300);a.add_argument('--cadical',default='cadical');a.add_argument('--checker',required=True);run(a.parse_args())
