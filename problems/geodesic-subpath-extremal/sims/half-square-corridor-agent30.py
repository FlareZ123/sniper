"""P15 n=36..39: replay Agent 9's exact half-square proof with the new D<=14 (D<=13 at n=36).
Conditional on the earlier order maxima; run in increasing order for induction.
Before using this, replay the diameter-15/16 proof and Agent 9's D>=17 proof.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import hashlib
import re
import runpy
import subprocess

HERE=Path(__file__).resolve().parent

def blob(path):
    data=path.read_bytes()
    return hashlib.sha1(f"blob {len(data)}\0".encode()+data).hexdigest()

def run(n,lo,hi,sanitize=False):
    assert 35<=n<=39 and 1<=lo<=hi<=n//2
    assert blob(HERE/"diameter-corridor-agent30.cpp")=="21b675ce79d6cfbe530fb3f8b646720b8c70a556"
    a9=runpy.run_path(str(HERE/"half-square-residual-agent9.py"))
    cutoff=runpy.run_path(str(HERE/"diameter-profile-agent9.py"))["split_cutoff"]
    ties=0
    with TemporaryDirectory() as td:
        work=Path(td)
        exe=a9["build"](work,sanitize=sanitize)
        for p in range(lo,hi+1):
            D=min(13 if n==36 else 14,cutoff(n,p))
            if D==0:
                print(n,p,"SKIP width",flush=True)
                continue
            H=min(p-1,D//2)
            assert 1<=H<=(6 if n==36 else 7)
            last=""
            with subprocess.Popen([str(exe),str(n),str(p),str(H)],cwd=work,
                    stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True) as proc:
                for line in proc.stdout:
                    print(line,end="",flush=True)
                    last=line.strip()
                assert proc.wait()==0,(n,p)
            m=re.fullmatch(fr"{n} {p} PASS H=(\d+) nodes=(\d+) leaves=(\d+) ties=(\d+)",last)
            assert m,(n,p,last)
            ties+=int(m[4])
    if lo==1 and hi==n//2:
        assert ties>0,(n,ties)
    print("CORRIDOR RESIDUAL PASS",n,lo,hi,"ties",ties,flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("n",type=int)
    p.add_argument("lo",type=int,nargs="?",default=1)
    p.add_argument("hi",type=int,nargs="?")
    p.add_argument("--sanitize",action="store_true")
    a=p.parse_args()
    run(a.n,a.lo,a.hi if a.hi is not None else a.n//2,a.sanitize)
