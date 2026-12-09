#!/usr/bin/env python3
"""Regenerate the fixed-anchor proof manifest; no solver claim is trusted."""
from pathlib import Path
import argparse, concurrent.futures, hashlib, re
import anchor_model as v2
import anchor_model_v1 as v1
import z3batch
HERE=Path(__file__).resolve().parent

def run(x):
    i,a,mode,near,depth,seconds,work=x
    if mode=='v2z':
        return z3batch.run((i,a,seconds,near,depth,False,False,work))
    assert mode in ('v1e','v1s','v2s')
    exact=mode=='v1e';mod=v2 if mode=='v2s' else v1
    return mod.solve((i,a,near,depth,seconds,work,exact,exact))

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--manifest',type=Path,default=HERE/'anchor-checkpoint-manifest.txt')
    p.add_argument('--seconds',type=int,default=240)
    p.add_argument('--jobs',type=int,default=4)
    p.add_argument('--work',type=Path,default=HERE/'anchor-replay')
    a=p.parse_args()
    prior={0,2,3,5,6,8};rows=v2.records();spec={}
    assert hashlib.sha256((HERE/'frontier.txt').read_bytes()).hexdigest()=='1d72d698fbeadfaba08e57167d4ce203d25a8b57e0332ecf079405fb51c1668d'
    for l in a.manifest.read_text().splitlines():
        if not l or l.startswith('#'):continue
        mode,n,d,pairs=l.split();n,d=int(n),int(d)
        for k in pairs.split(','):
            i,an=map(int,k.split('-'))
            assert i not in prior and an in rows[i][-1] and (i,an) not in spec
            spec[i,an]=(mode,n,d)
    jobs=[(i,an,m,n,d,a.seconds,a.work) for (i,an),(m,n,d) in sorted(spec.items())]
    done={}
    with concurrent.futures.ProcessPoolExecutor(a.jobs) as ex:
        for fut in concurrent.futures.as_completed([ex.submit(run,j) for j in jobs]):
            r=fut.result();print(*r,flush=True)
            i,an,status=r[:3]
            if status!='PASS':raise RuntimeError(('uncertified',r))
            m,n,d=spec[i,an];nv,nc,cnf,proof,msg=r[3:8]
            learned=re.search(r'(\d+) checked learned clauses',msg)
            assert learned
            done[i,an]=(i,an,m,n,d,nv,nc,cnf,proof,int(learned[1]))
    assert set(done)==set(spec)
    lines=['# row anchor model near depth variables clauses cnf-sha256 proof-sha256 checked-learned']+[' '.join(map(str,done[k])) for k in sorted(done)]
    s='\n'.join(lines)+'\n';a.work.mkdir(exist_ok=True,parents=True)
    (a.work/'detailed-manifest.txt').write_text(s)
    rem=[(i,an) for i,r in enumerate(rows) if i not in prior for an in r[-1] if (i,an) not in done]
    print('PASS coverage',len(done),'new exclusions;',len(rem),'remaining anchors;',len({i for i,an in rem}),'groups;',len({rows[i][:2] for i,an in rem}),'profiles')
    print('Actual detailed manifest SHA256',hashlib.sha256(s.encode()).hexdigest())
    # Proof producers may change their learned clauses with versions or timing.
    # This digest identifies the regenerated run; every exclusion was checked.

if __name__=='__main__':main()
