#!/usr/bin/env python3
"""Replay exact graph-clique exclusions for canonical seven-image mixed profiles."""
from pathlib import Path
import hashlib, subprocess, sys, tempfile
import numpy as np
from domain54 import domain, histograms

here = Path(__file__).resolve().parent
want = tuple(map(int, sys.argv[1:])) or (742,745,746)
with tempfile.TemporaryDirectory() as td:
    td = Path(td)
    profile = td / "profiles7.txt"
    with profile.open("wb") as out:
        subprocess.run([sys.executable,str(here/"nonheavy_profiles54.py"),"0,2,2,2,2,2,2"],stdout=out,check=True)
    assert hashlib.sha256(profile.read_bytes()).hexdigest()=="f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c"
    P=np.loadtxt(profile,dtype=np.int16).reshape(-1,7,7)
    assert len(P)==1063
    H=histograms(7)
    assert len(H)==177100
    binary=td/"clique70"
    subprocess.run(["g++","-O3","-std=c++17","-march=native",str(here/"nonheavy_clique70.cpp"),"-o",str(binary)],check=True)
    for i in want:
        assert 1<=i<=len(P)
        D=domain(P[i-1],H)
        f=td/"domain.txt"
        np.savetxt(f,D,fmt="%d")
        run=subprocess.run([str(binary),str(f),"12"],capture_output=True,text=True,check=True)
        print(i,len(D),run.stdout.strip(),flush=True)
        print(run.stderr,file=sys.stderr)
        assert run.stdout.strip()=="UNSAT", f"profile {i} not excluded"
