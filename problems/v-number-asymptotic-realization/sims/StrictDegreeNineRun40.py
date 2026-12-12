#!/usr/bin/env python3
"""Generate and independently replay a selected shard of the degree-nine census.
No timeout, SAT status, or checker failure counts as closure.
"""
import argparse, concurrent.futures, hashlib, importlib, json, pathlib, re, subprocess, sys

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--module',default='StrictDegreeNineD40')
    p.add_argument('--solver',required=True)
    p.add_argument('--checker',required=True)
    p.add_argument('--out',required=True,type=pathlib.Path)
    p.add_argument('--jobs',type=int,default=2)
    p.add_argument('--timeout',type=int,default=180)
    p.add_argument('--cases',default='')
    p.add_argument('--shard',type=int,default=0)
    p.add_argument('--shards',type=int,default=1)
    p.add_argument('--discard-proofs',action='store_true')
    a=p.parse_args()
    M=importlib.import_module(a.module);R=M.links()
    all_cases={(i,n) for i,r in enumerate(R) for n in range(M.bounds(r[1],r[2])[0],M.bounds(r[1],r[2])[1]+1)}
    J=[tuple(x) for x in json.loads(a.cases)] if a.cases else sorted(all_cases)
    if len(set(J))!=len(J) or not set(J)<=all_cases:raise ValueError('invalid case list')
    if not (0<=a.shard<a.shards and a.jobs>=1 and a.timeout>=1):raise ValueError('bad shard/timeout')
    J=J[a.shard::a.shards];a.out.mkdir(parents=True,exist_ok=True)
    def digest(p):
        with open(p,'rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
    def job(j):
        i,n=j;base=a.out/f'{i}-{n}';cnf=base.with_suffix('.cnf');lrat=base.with_suffix('.lrat');log=base.with_suffix('.log')
        C,_=M.make(R[i],n);C.write(cnf)
        with open(log,'w') as f:
            rc=subprocess.run([a.solver,'-q','--lrat','-t',str(a.timeout),str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT).returncode
        if rc!=20:return (i,n,'OPEN-'+str(rc),len(C.clauses),0,digest(cnf),'-')
        v=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True)
        if v.returncode:raise RuntimeError(f'{j}: LRAT rejected: {v.stdout} {v.stderr}')
        z=re.fullmatch(r'VERIFIED LRAT clauses=(\d+) actions=(\d+)\s*',v.stdout)
        if not z or int(z[1])!=len(C.clauses):raise RuntimeError(f'{j}: bad checker output')
        row=(i,n,'VERIFIED',int(z[1]),int(z[2]),digest(cnf),digest(lrat))
        if a.discard_proofs:cnf.unlink();lrat.unlink()
        return row
    rows=[]
    manifest=a.out/'manifest.tsv'
    with manifest.open('w') as f, concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        print('root\tn\tstatus\tclauses\tactions\tcnf_sha256\tlrat_sha256',file=f,flush=True)
        for future in concurrent.futures.as_completed([ex.submit(job,j) for j in J]):
            row=future.result();rows.append(row);print(*row,sep='\t',flush=True);print(*row,sep='\t',file=f,flush=True)
    assert {(i,n) for i,n,*_ in rows}==set(J) and len(rows)==len(J)
    verified=[x for x in rows if x[2]=='VERIFIED']
    print('VERIFIED',len(verified),'of',len(J),'clauses',sum(x[3] for x in verified),'actions',sum(x[4] for x in verified))
    return 0 if len(verified)==len(J) else 1
if __name__=='__main__':sys.exit(main())
