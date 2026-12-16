#!/usr/bin/env python3
"""Regenerate and verify all fixed-low cases with CaDiCaL and Lean LRAT.
Requires cadical 2.1.2 and Lean 4.36.0-rc2 (or compatible).
Run from this directory. No timeout or UNKNOWN is accepted.
"""
import argparse, csv, hashlib, re, subprocess, tempfile
from pathlib import Path
from w5_affine_full_cases_agent45 import cases, write
def sha(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cadical',default='cadical')
    p.add_argument('--lean',default='lean')
    p.add_argument('--output',default='w5_affine_replay.tsv')
    p.add_argument('--case',type=int,action='append')
    a=p.parse_args()
    base=Path(__file__).resolve().parent
    reps=cases(); ix=list(range(len(reps))) if a.case is None else a.case
    total=0
    with tempfile.TemporaryDirectory() as d, open(a.output,'w',newline='') as f:
        writer=csv.writer(f,delimiter='\t',lineterminator='\n')
        writer.writerow(['case','low','cnf_sha256','lrat_sha256','proof_actions'])
        for i in ix:
            low=reps[i];cnf=Path(d)/'case.cnf';pr=Path(d)/'case.lrat'
            assert write(cnf,low)==(2680,6900)
            s=subprocess.run([a.cadical,'-q','--lrat',str(cnf),str(pr)],capture_output=True,text=True)
            if s.returncode!=20:raise RuntimeError(f'case {i}: not UNSAT: {s.stdout} {s.stderr}')
            q=subprocess.run([a.lean,'--run',str(base/'C4CheckLRATAgent11.lean'),str(cnf),str(pr)],capture_output=True,text=True)
            m=re.search(r'LRAT accepted: 6900 clauses; (\d+) proof actions',q.stdout)
            if q.returncode!=0 or not m:raise RuntimeError(f'case {i}: Lean rejected: {q.stdout} {q.stderr}')
            n=int(m[1]);total+=n
            writer.writerow([i,''.join(map(str,low)),sha(cnf),sha(pr),n]);f.flush()
            print(i,low,'PASS',n,flush=True)
            pr.unlink()
    print(f'PASS {len(ix)} cases, {total} LRAT actions')
if __name__=='__main__':main()
