#!/usr/bin/env python3
"""Replay the 501 residual fixed-U literal closures of A101's retained D3 prefix.
Run from any directory; CADICAL and LEAN environment variables select executables.
"""
import argparse, base64, concurrent.futures as cf, gzip, hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path
from fixed_u_sat_d3_agent3 import cases, encode

P=Path(__file__).resolve().parent
RAW="53db96ccad78912655c7ec5130356bc2a044b089dc0a8db3ad39da76297420f5"
CENSUS="96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81"
INPUT="4ff2ff79a2b2b93e3aeacc87db5e7f0c5b31cdbab8ee5451532d72a8da19be98"
ORDERED_CNF="37db551d47a43f93582884d8167e29afc00e59865e959dd214060ee972dd2d6e"

def sha(b): return hashlib.sha256(b).hexdigest()

def make_input():
    d=json.loads((P/"c2_completed_prefix_agent101.json").read_text())
    raw=gzip.decompress(base64.b64decode(d["stages"]["joint_d3"]["gzip_base64"]))
    assert sha(raw)==RAW, sha(raw)
    s=subprocess.check_output([sys.executable,str(P/"census309_agent9.py")])
    assert sha(s)==CENSUS, sha(s)
    ss=s.decode().splitlines()
    assert len(ss)==1479
    out=[]
    for line in raw.decode().splitlines():
        x=line.split()
        assert len(x)==90
        i=int(x[0])
        assert 640<=i<845
        u=list(map(int,x[2:]))
        assert sum(u[j:j+8]==[1]*8 for j in range(0,88,8))==3
        out.append(" ".join([x[0],*ss[i].split(),*x[2:]]))
    assert len(out)==501 and len(set(out))==501
    b=("\n".join(out)+"\n").encode()
    assert sha(b)==INPUT,sha(b)
    return b

def run(job):
    j,(idx,s,u),seconds=job
    with tempfile.TemporaryDirectory(prefix=f"medial_d3_{j}_") as td:
        cnf=Path(td)/"case.cnf"; lrat=Path(td)/"case.lrat"
        c=encode(s,u,"rank"); c.write(cnf)
        digest=sha(cnf.read_bytes()); n,m=c.n,len(c.clauses); del c
        q=subprocess.run([os.environ.get("CADICAL","cadical"),"--lrat","--no-binary","--checkproof=2","-q","-t",str(seconds),str(cnf),str(lrat)],capture_output=True,timeout=seconds+15)
        assert q.returncode==20,(j,q.returncode,q.stderr)
        q=subprocess.run([os.environ.get("LEAN","lean"),"--run",str(P/"CheckRankLRAT9.lean"),str(cnf),str(lrat)],capture_output=True,text=True,timeout=max(90,seconds*3))
        a=re.search(r"LRAT check PASS: (\d+) clauses, (\d+) proof actions",q.stdout)
        assert q.returncode==0 and a and int(a[1])==m,(j,q.stdout,q.stderr)
        return j,idx,n,m,int(a[2]),digest

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--workers",type=int,default=3)
    p.add_argument("--seconds",type=int,default=60)
    p.add_argument("--input-out",type=Path)
    p.add_argument("--generate-only",action="store_true")
    a=p.parse_args()
    b=make_input()
    if a.input_out: a.input_out.write_bytes(b)
    if a.generate_only:
        print("PASS input",len(b),INPUT); return
    with tempfile.TemporaryDirectory(prefix="medial_d3_inputs_") as td:
        inp=Path(td)/"cases.txt"; inp.write_bytes(b)
        data=list(cases(inp))
        assert len(data)==501
        rows=[]
        with cf.ProcessPoolExecutor(a.workers) as pool:
            jobs=[pool.submit(run,(j,x,a.seconds)) for j,x in enumerate(data)]
            for f in cf.as_completed(jobs):
                row=f.result(); rows.append(row); print(*row,flush=True)
        rows.sort()
        assert [x[0] for x in rows]==list(range(501))
        digest=sha(("".join(x[5]+"\n" for x in rows)).encode())
        assert digest==ORDERED_CNF,digest
        print("PASS all",len(rows),"actions",sum(x[4] for x in rows),"ordered CNFs",digest)

if __name__=="__main__": main()
