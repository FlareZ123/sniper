#!/usr/bin/env python3
"""Replay the two independent nonlinear exclusion components."""
from pathlib import Path
import subprocess,sys,tempfile
P=Path(__file__).resolve().parent
CASES=[(6,2,0),(7,2,0),(8,2,13044),(8,3,0),(9,2,95273),(9,3,0),(10,3,207816),(10,4,0),(11,3,503667),(11,4,0),(12,3,1277235),(12,4,1571855),(12,5,0)]
with tempfile.TemporaryDirectory() as d:
    exe=Path(d)/"factor-census"
    subprocess.run(["g++","-std=c++17","-O3",str(P/"order17-factor-census-agent3.cpp"),"-o",str(exe)],check=True)
    for r,f,t in CASES:
        run=subprocess.run([str(exe),str(r),str(f)],check=True,capture_output=True,text=True)
        assert not run.stdout.strip(),(r,f,run.stdout)
        assert run.stderr.strip()==f"17 {r} {f} factors=0 oddtests={t}",run.stderr
        print(run.stderr.strip(),flush=True)
subprocess.run([sys.executable,str(P/"order17-direct-quadratics-agent3.py")],check=True)
print("PASS: independent nonlinear exclusion through order 17 for r <= 12")
