#!/usr/bin/env python3
"""Replay all 304 exact cap-15 branches and the literal upper witness.
Requires Python 3, g++ (C++17), and an AVX2-capable CPU.
No time limit or heuristic stopping rule is used.
"""
import argparse
import concurrent.futures
import itertools
from pathlib import Path
import re
import subprocess
import tempfile

EXPECTED = {1:(240,103066869), 2:(16,72862), 3:(16,62),
            6:(16,25), 9:(16,16)}
WITNESS = [0,5,7,4,17,13,10,9,6,2,15,3,14,16,8,12,1,11]
ROW9 = [0,7,8,1,6,6,5,8,1]

def triples(f):
    n=len(f)
    return [(i,j,k) for i,j,k in itertools.combinations(range(n),3)
            if ((j-i)*(f[k]-f[i])-(k-i)*(f[j]-f[i]))%n==0]

def check():
    if sorted(WITNESS)!=list(range(18)) or len(triples(WITNESS))!=16:
        raise RuntimeError("Bad permutation witness")
    if len(triples(ROW9))!=3:
        raise RuntimeError("Bad modulus-9 function witness")
    print("Literal witnesses:", len(triples(ROW9)), len(triples(WITNESS)), flush=True)
    jobs=[(1,x,y) for x in range(2,18) for y in range(2,18) if x!=y]
    jobs.extend((d,x,-1) for d in (2,3,6,9)
                for x in range(1,18) if x!=d)
    if len(jobs)!=304 or len(set(jobs))!=304:
        raise RuntimeError("Wrong partition")
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--workers",type=int,default=4)
    args=parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/"exact18"
        source=Path(__file__).with_name("cyclic_exact18_agent52.cpp")
        subprocess.run(["g++","-O3","-mavx2","-std=c++17",str(source),"-o",str(exe)],check=True)
        def run(job):
            d,x,y=job
            r=subprocess.run([str(exe),str(d),"15",str(x),str(y),"-1","0","18"],
                             text=True,capture_output=True,check=True)
            pat=(rf"UNSAT d={d} cap=15 roots={x},{y},-1 nodes=(\d+) "
                 r"prunes=[\d,]+ dep=[\d,]+\n")
            m=re.fullmatch(pat,r.stdout)
            if not m or r.stderr!="masks 39\n":
                raise RuntimeError((job,r.stdout,r.stderr))
            return d,int(m[1])
        actual={d:[0,0] for d in EXPECTED}
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
            for d,nodes in pool.map(run,jobs):
                actual[d][0]+=1
                actual[d][1]+=nodes
        actual={d:tuple(v) for d,v in actual.items()}
        if actual!=EXPECTED:
            raise RuntimeError((actual,EXPECTED))
        print("PASS",actual,"total",sum(v[1] for v in actual.values()))
if __name__=="__main__":
    check()
