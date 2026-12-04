#!/usr/bin/env python3
"""Replay the exact finite horizon tests and uniform 13-ply certificate."""
import pathlib
import re
import subprocess
import tempfile
import sys

here = pathlib.Path(__file__).resolve().parent
def run(exe, args, expected):
    out = subprocess.check_output([str(exe), *map(str, args)], text=True)
    last = out.splitlines()[-1]
    print(last, flush=True)
    assert re.search(r"\bresult=" + expected + r"\b", last), out

def main():
    with tempfile.TemporaryDirectory() as d:
        d=pathlib.Path(d)
        for name in ("finite", "uniform"):
            subprocess.run(["g++", "-std=c++20", "-O3", str(here/(name+".cpp")),
                            "-o", str(d/name)], check=True)
        for n in range(5,17):
            lo,hi=(9,10) if n==5 else ((7,8) if n<=8 else (6,7))
            if n==16:
                for i in range(8):
                    for j in range(i,8):
                        run(d/"finite",[n,lo,22,i*n+j,0,0],"NO")
            else:
                run(d/"finite",[n,lo,22,-1,0,0],"NO")
            run(d/"finite",[n,hi,20 if n>=15 else 22,-1,3 if n>=14 else 0,0],"YES")
        run(d/"uniform",[9,7,19,4,4,0],"YES")
    print("ALL TESTS PASS")
if __name__=="__main__":
    main()
