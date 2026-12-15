"""Reproduce all 66 direct scalar quotient exclusions using CaDiCaL and Lean LRAT."""
import argparse,concurrent.futures,hashlib,os,pathlib,re,subprocess,tempfile
from quotient_scalar141 import cases,encode
HERE=pathlib.Path(__file__).resolve().parent
EXPECTED="8018e71071c1207d25e48cd9479294e658be05c40b653418ad00800fae200d70"
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def run(job,root,solver,lean,timeout):
    w,i,h,o,e=job;cnf=root/f"{w}-{i}.cnf";lrat=root/f"{w}-{i}.lrat"
    c=encode(w,h,o,e);c.output(str(cnf));ch=sha(cnf)
    proc=subprocess.run([solver,"-q","--lrat","-t",str(timeout),str(cnf),str(lrat)],capture_output=True,text=True,timeout=timeout+20)
    if proc.returncode!=20:raise RuntimeError(f"not UNSAT {w},{i}: {proc.returncode} {proc.stdout[-1000:]} {proc.stderr[-1000:]}")
    check=subprocess.run([lean,"--run",str(HERE/"VerifyQuot141.lean"),str(cnf),str(lrat)],capture_output=True,text=True,timeout=240)
    m=re.search(r"PASS \d+ clauses; (\d+) LRAT actions",check.stdout)
    if check.returncode or not m:raise RuntimeError(f"Lean {w},{i}: {check.stdout} {check.stderr}")
    print(f"PASS {w},{i} {h} {o} charge={e} actions={m[1]}",flush=True)
    ph=sha(lrat);cnf.unlink();lrat.unlink()
    return w,i,ch,ph,int(m[1])
def main():
    p=argparse.ArgumentParser();p.add_argument("--jobs",type=int,default=2);p.add_argument("--solver",default="cadical");p.add_argument("--lean",default="lean");p.add_argument("--timeout",type=int,default=300);a=p.parse_args()
    jobs=[(w,i,h,o,e) for w in range(1,5) for i,(h,o,e) in enumerate(cases(w))]
    assert [len(list(cases(w))) for w in range(1,5)]==[31,6,17,12]
    with tempfile.TemporaryDirectory() as d:
        with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
            results=sorted(ex.map(lambda j:run(j,pathlib.Path(d),a.solver,a.lean,a.timeout),jobs))
    digest=lambda ix:hashlib.sha256("".join(f"{r[0]},{r[1]},{r[ix]}\n" for r in results).encode()).hexdigest()
    assert digest(2)==EXPECTED,(digest(2),EXPECTED)
    print("ALL 66 VERIFIED; CNF manifest",digest(2),"proof manifest",digest(3),"LRAT actions",sum(r[4] for r in results),flush=True)
if __name__=="__main__":main()
