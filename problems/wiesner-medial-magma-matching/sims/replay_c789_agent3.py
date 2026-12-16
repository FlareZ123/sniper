#!/usr/bin/env python3
"""Replay fixed-U completion CNFs at C>=7 with optional compiled Lean checker.
Generate the ordered residual input using the projector in the stratum note.
"""
import argparse, concurrent.futures as cf, hashlib, os, re, subprocess, tempfile
from pathlib import Path
from fixed_u_sat_c789_agent3 import cases,encode
from close_lrat_agent3 import append_empty
P=Path(__file__).resolve().parent

def run(job):
    j,(idx,s,u),restoration,seconds,checker,cadical,lean=job
    with tempfile.TemporaryDirectory(prefix=f"medial_c789_{j}_") as td:
        cnf=Path(td)/"case.cnf"; proof=Path(td)/"case.lrat"
        c=encode(s,u,restoration);c.write(cnf)
        digest=hashlib.sha256(cnf.read_bytes()).hexdigest();n,m=c.n,len(c.clauses);del c
        q=subprocess.run([cadical,"--lrat","--no-binary","--checkproof=2","-q","-t",str(seconds),str(cnf),str(proof)],capture_output=True,timeout=seconds+15)
        assert q.returncode==20,(j,q.returncode,q.stderr)
        cmd=([checker] if checker else [lean,"--run",str(P/"CheckRankLRAT9.lean")])+[str(cnf),str(proof)]
        def check():
            q=subprocess.run(cmd,capture_output=True,text=True,timeout=max(90,seconds*3))
            a=re.search(r"LRAT check PASS: (\d+) clauses, (\d+) proof actions",q.stdout)
            return q,a
        q,a=check()
        if (q.returncode or not a or int(a[1])!=m) and append_empty(cnf,proof):q,a=check()
        assert q.returncode==0 and a and int(a[1])==m,(j,q.stdout,q.stderr)
        return j,idx,"PASS",n,m,int(a[2]),digest

def main():
    p=argparse.ArgumentParser()
    p.add_argument("input",type=Path);p.add_argument("ledger",type=Path)
    p.add_argument("--restoration",type=int,choices=[0,1],default=0)
    p.add_argument("--workers",type=int,default=4);p.add_argument("--seconds",type=int,default=60)
    p.add_argument("--checker",default=os.environ.get("CHECKER"))
    p.add_argument("--cadical",default=os.environ.get("CADICAL","cadical"))
    p.add_argument("--lean",default=os.environ.get("LEAN","lean"))
    a=p.parse_args()
    data=list(cases(a.input));rows={}
    if a.ledger.exists():
        for l in a.ledger.read_text().splitlines():
            t=l.split()
            if t and t[2]=="PASS":rows[int(t[0])]=t
    jobs=[(j,x,a.restoration,a.seconds,a.checker,a.cadical,a.lean) for j,x in enumerate(data) if j not in rows]
    print("JOBS",len(jobs),flush=True)
    with a.ledger.open("a",buffering=1) as out,cf.ProcessPoolExecutor(a.workers) as pool:
        for f in cf.as_completed([pool.submit(run,x) for x in jobs]):
            row=f.result();print(*row,file=out,flush=True);print(*row,flush=True);rows[row[0]]=row
    assert set(rows)==set(range(len(data)))
    hashes="".join(str(rows[j][6])+"\n" for j in range(len(data)))
    print("PASS all",len(rows),"actions",sum(int(x[5]) for x in rows.values()),"ordered CNFs",hashlib.sha256(hashes.encode()).hexdigest())
if __name__=="__main__":main()
