#!/usr/bin/env python3
"""A95 bounded n=18 exact signed-cycle experiment; no numerical extrapolation."""
import argparse, os, pathlib, subprocess, tempfile
from fractions import Fraction

parser=argparse.ArgumentParser()
parser.add_argument("side", choices=["lower","upper","upper-small","lower-fine"])
parser.add_argument("--scratch",type=pathlib.Path,required=True)
a=parser.parse_args()
here=pathlib.Path(__file__).resolve().parents[1]
work=a.scratch.resolve()
work.mkdir(parents=True,exist_ok=True)
os.chdir(work)
archive=here/"im-results/selective-batch-agent15.tar.gz"
assert subprocess.check_output(["git","hash-object",str(archive)],text=True).strip()=="30306594bb0712f58bf440e4d89f4045b2935b69"
subprocess.run(["tar","-xzf",str(archive)],check=True)
cases={
 "lower": (10,2,1,70,[4,3,3]),
 "upper": (11,2,-1,77,[4,4,3]),
 "upper-small": (11,1,-1,77,[4,4,3]),
 "lower-fine": (10,0,1,70,[3,3,2,2]),
}
t,L,sign,H,b=cases[a.side]
assert sum(b)==t
env=os.environ.copy()
env.update(COUNT="1",MASS="1",SPLIT="1",STARTDOT="23",ANCHOR=str(work/"anchor.bin"))
subprocess.run(["g++","-O3","-march=native","-fopenmp","-std=c++17","selbatch15mass.cpp","-o","solver"],check=True)
cmd=["./solver","18",str(L),str(sign),str(H),"1657","100",*map(str,b)]
print("COMMAND",*cmd,flush=True)
subprocess.run(cmd,env=env,check=True)
print("A95 native invocation complete; inspect exact signs, phase-equal ratios and all residue dots before claiming a separator.",flush=True)
