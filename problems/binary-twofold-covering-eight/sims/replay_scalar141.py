"""Reproduce all 66 direct scalar quotient exclusions using CaDiCaL and Lean LRAT."""
import argparse,concurrent.futures,hashlib,pathlib,re,subprocess,tempfile
from quotient_scalar141 import cases,encode
HERE=pathlib.Path(__file__).resolve().parent
# Exact regenerated CNF digest, observed independently in Actions run 49469236015
# (all 66 LRAT checks passed before the old digest assertion failed).
# Historical digest at blob 0cdb8daf0d6c87380ed71192fdbb71e788ad8532:
# 8018e71071c1207d25e48cd9479294e658be05c40b653418ad00800fae200d70
EXPECTED="3d94c52cca3bb8c1ac3b5512c860942afa18e34529d3017eb1ae04a4dad5a535"

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def manifest_digest(rows, ix):
    return hashlib.sha256("".join(f"{r[0]},{r[1]},{r[ix]}\n" for r in rows).encode()).hexdigest()

def stage_inputs(jobs,root):
    """Generate the complete ordered input manifest before launching any solver."""
    staged=[]
    for job in jobs:
        w,i,h,o,e=job
        cnf=root/f"{w}-{i}.cnf"
        c=encode(w,h,o,e);c.output(str(cnf))
        staged.append((job,cnf,sha(cnf)))
    digest=manifest_digest(sorted((job[0],job[1],ch) for job,_,ch in staged),2)
    if digest!=EXPECTED:
        raise RuntimeError(f"CNF manifest mismatch before solver: {digest} != {EXPECTED}")
    print(f"INPUTS PASS {len(staged)} branches; CNF manifest {digest}",flush=True)
    return staged,digest

def run(staged,solver,lean,timeout):
    job,cnf,ch=staged
    w,i,h,o,e=job;lrat=cnf.with_suffix(".lrat")
    if sha(cnf)!=ch:
        raise RuntimeError(f"CNF changed after preflight {w},{i}")
    proc=subprocess.run([solver,"-q","--lrat","-t",str(timeout),str(cnf),str(lrat)],capture_output=True,text=True,timeout=timeout+20)
    if proc.returncode!=20:raise RuntimeError(f"not UNSAT {w},{i}: {proc.returncode} {proc.stdout[-1000:]} {proc.stderr[-1000:]}")
    check=subprocess.run([lean,"--run",str(HERE/"VerifyQuot141.lean"),str(cnf),str(lrat)],capture_output=True,text=True,timeout=240)
    m=re.search(r"PASS \d+ clauses; (\d+) LRAT actions",check.stdout)
    if check.returncode or not m:raise RuntimeError(f"Lean {w},{i}: {check.stdout} {check.stderr}")
    print(f"PASS {w},{i} {h} {o} charge={e} actions={m[1]}",flush=True)
    ph=sha(lrat);cnf.unlink();lrat.unlink()
    return w,i,ch,ph,int(m[1])

def main():
    p=argparse.ArgumentParser();p.add_argument("--jobs",type=int,default=2);p.add_argument("--solver",default="cadical");p.add_argument("--lean",default="lean");p.add_argument("--timeout",type=int,default=300)
    p.add_argument("--inputs-only",action="store_true",help="verify the full input manifest without SAT or LRAT execution")
    a=p.parse_args()
    jobs=[(w,i,h,o,e) for w in range(1,5) for i,(h,o,e) in enumerate(cases(w))]
    if [len(list(cases(w))) for w in range(1,5)]!=[31,6,17,12]:
        raise RuntimeError("Unexpected scalar quotient case census")
    with tempfile.TemporaryDirectory() as d:
        staged,digest=stage_inputs(jobs,pathlib.Path(d))
        if a.inputs_only:return
        with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
            results=sorted(ex.map(lambda j:run(j,a.solver,a.lean,a.timeout),staged))
    if manifest_digest(results,2)!=digest:
        raise RuntimeError("Completed case manifest differs from preflight")
    print("ALL 66 VERIFIED; CNF manifest",digest,"proof manifest",manifest_digest(results,3),"LRAT actions",sum(r[4] for r in results),flush=True)

if __name__=="__main__":main()
