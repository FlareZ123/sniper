#!/usr/bin/env python3
"""Reproduce the exact unrestricted order-25 exclusion and completed n=26 cases.
Use from this directory. No timeout counts as success. --all26 also runs the
single still-pending case; it asserts only completed EXCLUDED outputs.
"""
import argparse, pathlib, subprocess, tempfile
from concurrent.futures import ThreadPoolExecutor
P=pathlib.Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument("--jobs",type=int,default=1)
ap.add_argument("--order",type=int,choices=(25,26),default=25)
ap.add_argument("--all26",action="store_true")
a=ap.parse_args()
with tempfile.TemporaryDirectory() as tmp:
    direct=pathlib.Path(tmp)/"direct"
    catalogue=pathlib.Path(tmp)/"catalogue"
    for src,exe in [("clique_five_support_agent17.cpp",direct),
                    ("clique_five_catalogue_agent17.cpp",catalogue)]:
        subprocess.run(["g++","-O3","-std=c++17",str(P/src),"-o",str(exe)],check=True)
    hard={102} if a.order==25 else {84,85,86,87,90,91,92,95,106,107,138}
    pending=set() if a.order==25 or a.all26 else {138}
    ids=[i for i in range(1,103 if a.order==25 else 139) if i not in pending]
    def run(i):
        exe=catalogue if i in hard else direct
        cmd=[str(exe),str(a.order),str(i)]
        if exe==direct:cmd.append(str(i))
        x=subprocess.run(cmd,check=True,text=True,capture_output=True)
        assert "EXCLUDED" in x.stdout and "FOUND" not in x.stdout,(i,x.stdout,x.stderr)
        return i,x.stdout.strip().replace("\n"," ")
    with ThreadPoolExecutor(max_workers=a.jobs) as pool:
        for i,line in pool.map(run,ids):print(i,line,flush=True)
    print("EXCLUDED PATTERNS",len(ids),"of",102 if a.order==25 else 138)
