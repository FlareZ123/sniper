#!/usr/bin/env python3
"""Replay the pure e=4, B=3, K=5 marked-slope certificate."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from itertools import combinations
from pathlib import Path
import subprocess
HERE=Path(__file__).resolve().parent
def shapes(u):
    for plus in combinations(range(2*u-3),u):
        plus=set(plus)
        s="".join("+" if j in plus else "-" for j in range(2*u))
        h=0
        for c in s:
            h+=1 if c=="+" else -1
            if h<0: break
        else:
            assert h==0
            yield s
def run(s):
    sh,u,b,n=subprocess.check_output([str(HERE/"marked_bound39"),"3","5",s],text=True).split()
    assert sh==s
    return int(u.split("=")[1]),int(b.split("=")[1]),int(n.split("=")[1])
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--jobs",type=int,default=1)
    args=ap.parse_args()
    jobs=[s for u in range(3,9) for s in shapes(u)]
    assert len(jobs)==804
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows=list(pool.map(run,jobs))
    expected={3:(1,288,36360),4:(4,2304,1054447),5:(14,10192,17514137),6:(48,18792,151818923),7:(165,29952,553179599),8:(572,24360,589643071)}
    for u in expected:
        a=[(b,n) for v,b,n in rows if v==u]
        got=(len(a),max(b for b,n in a),sum(n for b,n in a))
        assert got==expected[u],(u,got)
        print(u,*got)
    assert max(b for u,b,n in rows)==29952<24*13*12*11
    print("PASS: all-order pure e=4 B=3 K=5 (analytic bridges as documented)")
if __name__=="__main__":main()
