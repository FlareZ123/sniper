#!/usr/bin/env python3
"""Replay the exact carry-four B=3, K=4 marked-recurrence certificate."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from itertools import combinations
from pathlib import Path
import subprocess

HERE=Path(__file__).resolve().parent

def shapes(U,E):
    for plus in combinations(range(2*U-E),U):
        plus=set(plus)
        s="".join("+" if j in plus else "-" for j in range(2*U))
        h=0
        for c in s:
            h+=1 if c=="+" else -1
            if h<0:
                break
        else:
            assert h==0
            yield s

def run_shape(s):
    out=subprocess.check_output([str(HERE/"marked_bound39"),"3","4",s],text=True).strip()
    sh,u,b,n=out.split()
    assert sh==s
    return sh,int(u.split("=")[1]),int(b.split("=")[1]),int(n.split("=")[1])

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--jobs",type=int,default=1)
    args=ap.parse_args()
    jobs=[s for U in range(3,8) for s in shapes(U,3)]
    assert len(jobs)==232
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows=list(pool.map(run_shape,jobs))
    expected={3:(1,324,23475),4:(4,1048,497682),5:(14,2488,4777457),6:(48,3888,18301162),7:(165,3216,20070696)}
    for U in range(3,8):
        v=[(b,n) for s,u,b,n in rows if u==U]
        got=len(v),max(b for b,n in v),sum(n for b,n in v)
        assert got==expected[U],(U,got)
        print(U,*got)
    residual=[(s,b) for s,u,b,n in rows if b>3744]
    assert residual==[("+-+-+-+++---",3888)],residual
    assert max(b for s,u,b,n in rows)<4368
    out=subprocess.check_output([str(HERE/"marked_gap_census39"),"3","3","4","15","15",residual[0][0]],text=True).strip()
    print(out)
    assert out=="+-+-+-+++--- tmax=15 tmin=10 states=2002 nodes=97434425 layouts=32460252 groups=6309446 failures=0 max_scaled_weight=720 max_ratio=720/3744"
    print("PASS: all-order pure e=4 B=3 K=4 factorial fiber bound (analytic bridges as documented).")

if __name__=="__main__":
    main()
