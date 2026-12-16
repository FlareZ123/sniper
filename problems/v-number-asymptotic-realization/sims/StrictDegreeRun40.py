#!/usr/bin/env python3
"""Generate every root CNF, obtain LRAT, replay with Lean's verified checker.
Run from sims directory; proof files may occupy several GB. No timeouts are
interpreted as closure. Solver exit 20 and checker exit 0 required for every row.
"""
import argparse, concurrent.futures, hashlib, importlib, pathlib, re, subprocess

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--module',default='StrictDegreeEight40')
    p.add_argument('--solver',required=True)
    p.add_argument('--checker',required=True)
    p.add_argument('--out',required=True,type=pathlib.Path)
    p.add_argument('--jobs',type=int,default=2)
    p.add_argument('--discard-proofs',action='store_true',help='Delete CNF/LRAT only after successful replay and hashing.')
    a=p.parse_args();M=importlib.import_module(a.module);R=M.links();a.out.mkdir(parents=True,exist_ok=True)
    J=[(i,n) for i,r in enumerate(R) for n in range(M.bounds(r[1],r[2])[0],M.bounds(r[1],r[2])[1]+1)]
    def digest(p):
        with open(p,'rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
    def job(j):
        i,n=j;base=a.out/f'{i}-{n}';cnf=base.with_suffix('.cnf');lrat=base.with_suffix('.lrat');log=base.with_suffix('.log')
        C,_=M.make(R[i],n);C.write(cnf)
        with open(log,'w') as f:
            rc=subprocess.run([a.solver,'-q','--lrat',str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT).returncode
        if rc!=20:raise RuntimeError(f'{j}: solver exit {rc}; not closed; inspect {log}')
        v=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True)
        if v.returncode:raise RuntimeError(f'{j}: LRAT rejected: {v.stdout} {v.stderr}')
        z=re.fullmatch(r'VERIFIED LRAT clauses=(\d+) actions=(\d+)\s*',v.stdout)
        if not z or int(z[1])!=len(C.clauses):raise RuntimeError(f'{j}: bad checker output')
        row=(i,n,int(z[1]),int(z[2]),digest(cnf),digest(lrat))
        if a.discard_proofs:cnf.unlink();lrat.unlink()
        return row
    rows=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        for f in concurrent.futures.as_completed([ex.submit(job,j) for j in J]):
            row=f.result();rows.append(row);print(*row,sep='\t',flush=True)
    assert {(i,n) for i,n,*_ in rows}==set(J) and len(rows)==len(J)
    with open(a.out/'manifest.tsv','w') as f:
        print('root\tn\tclauses\tactions\tcnf_sha256\tlrat_sha256',file=f)
        for row in sorted(rows):print(*row,sep='\t',file=f)
    print('PASS',len(rows),'clauses',sum(x[2] for x in rows),'actions',sum(x[3] for x in rows))
if __name__=='__main__':main()
