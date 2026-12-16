#!/usr/bin/env python3
"""Reproduce the exact rank-coupled CNFs, obtain fresh LRAT, and require Lean acceptance."""
import argparse, hashlib, subprocess, tempfile
from pathlib import Path

HASHES = {
  432: "c10104a198cac0418951d5072f6f01979c66b57f8bd7df506e2dce9c050ee1d5",
  440: "bb48f404ded70191ff36276d0e0c312728171ce1ff5bee841b0a208e8189555b",
  448: "574777a2130079bd5d28132ee5fedb7811dacadf328850fd9bca8dc329789dd4",
  456: "add16482147f2936f49f28798ffef6e131f327ef076acbe08e0d2d13312f71f8",
  464: "f9592dab6a5668cbf2a1217907e51dd9c93798da77f962d394db8c968f296b5a",
  472: "93c85e88497e3c544f0dc002b5adcb72a6219beb7163381d7b239bfff2d4f0d3"
}
def main():
    p=argparse.ArgumentParser()
    p.add_argument("indices",nargs="*",type=int,default=[448,456,464,472])
    p.add_argument("--seconds",type=int,default=600)
    a=p.parse_args()
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        for i in a.indices:
            cnf=Path(td)/f"{i}.cnf"
            lrat=Path(td)/f"{i}.lrat"
            subprocess.run(["python3",str(here/"rank_table_sat37.py"),str(i),str(cnf)],check=True)
            actual=hashlib.sha256(cnf.read_bytes()).hexdigest()
            if actual!=HASHES[i]: raise RuntimeError(f"CNF hash mismatch {i}: {actual}")
            result=subprocess.run(["cadical","--lrat","--no-binary","-t",str(a.seconds),str(cnf),str(lrat)])
            if result.returncode!=20: raise RuntimeError(f"not UNSAT {i}: {result.returncode}")
            subprocess.run(["lean","--run",str(here/"CheckRankLRAT37.lean"),str(cnf),str(lrat)],check=True)
            print(f"VERIFIED {i} {actual}",flush=True)
            cnf.unlink()
            lrat.unlink()
if __name__=="__main__":main()
