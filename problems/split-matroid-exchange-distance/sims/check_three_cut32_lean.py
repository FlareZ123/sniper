#!/usr/bin/env python3
"""Replay each generated witness theorem separately. Run with Lean 4.36.0-rc2."""
import argparse
import concurrent.futures
import os
from pathlib import Path
import re
import subprocess
import sys

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("generated",type=Path)
    ap.add_argument("--lean",default="lean")
    ap.add_argument("--jobs",type=int,default=2)
    args=ap.parse_args()
    root=args.generated.resolve()
    source=Path(__file__).resolve().with_name("ThreeCut32.lean")
    lean=args.lean
    subprocess.run([lean,"-DwarningAsError=true","-o",str(root/"ThreeCut32.olean"),str(source)],check=True)
    files=[]
    for g in sorted(root.glob("ThreeCut32Cases*.lean")):
        s=g.read_text();i=s.index("def c");head=s[:i]
        for block in re.split(r"(?=^def c\d+_\d+ : List Node)",s[i:],flags=re.M):
            if not block:continue
            n=re.match(r"def (c\d+_\d+)",block).group(1)
            f=root/("Kernel_"+n+".lean");f.write_text(head+block);files.append(f)
    assert len(files)==137
    def run(f):
        p=subprocess.run([lean,"-DwarningAsError=true",str(f)],cwd=root,env={**os.environ,"LEAN_PATH":str(root)},stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=300)
        (root/(f.stem+".log")).write_text(p.stdout)
        ok=p.returncode==0 and "sorryAx" not in p.stdout and "Lean.ofReduceBool" not in p.stdout and "depends on axioms:" in p.stdout
        return f.name,ok
    bad=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
        for name,ok in ex.map(run,files):
            print(name,"PASS" if ok else "FAIL",flush=True)
            if not ok:bad.append(name)
    print("TOTAL",len(files)-len(bad),"/",len(files),"bad",bad,flush=True)
    return bool(bad)
if __name__=="__main__":sys.exit(main())
