#!/usr/bin/env python3
"""Replay the exact unrestricted six-clique exclusion at n=28..31."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from itertools import product
from math import inf
from pathlib import Path
import subprocess
import re

def chain(w):
    L=len(w)
    z=[sum(w)+L]
    mi=inf
    for j in range(1,L):
        z.append(min(w[j-1],w[j]+mi,sum(w[j:])+L-j))
        mi=min(mi,w[j-1])
    return z+[0]

def admissible(g):
    m=len(g)
    for i,a in enumerate(g):
        w=g[i+1:]+g[:i]
        c=chain(w)
        d=chain(w[::-1])[::-1]
        for r in range(a):
            q=a-1-r
            f=sorted(min(r+x,q+y) for x,y in zip(c,d))
            if any(x<j for j,x in enumerate(f)):
                return False
    return True

def canon(g):
    return min(t[i:]+t[:i] for t in (g,g[::-1]) for i in range(len(g)))

def patterns(n,m=6):
    G=n-m
    cap=G-1-m*(m-1)//2
    for prefix in product(range(2,cap+1),repeat=m-1):
        end=G-sum(prefix)
        if 2<=end<=cap:
            g=prefix+(end,)
            if g==canon(g):
                yield g

def run_one(g,exe):
    p=subprocess.run([exe,*map(str,g)],text=True,capture_output=True,check=True)
    lines=p.stdout.splitlines()
    result=[l for l in lines if l.startswith("EXCLUDED ")]
    if len(result)!=1 or any(l.startswith("FOUND") for l in lines):
        raise RuntimeError(f"unexcluded {g}: {p.stdout}\n{p.stderr}")
    counts=list(map(int,re.findall(r"=(\d+)",result[0])))
    assert len(counts)==9
    return g,lines,counts

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--solver",default="./clique_six")
    parser.add_argument("--first",type=int,default=28)
    parser.add_argument("--last",type=int,default=31)
    parser.add_argument("--jobs",type=int,default=1)
    parser.add_argument("--base-only",action="store_true")
    args=parser.parse_args()
    exe=str(Path(args.solver).resolve())
    expected={28:(144,2),29:(256,16),30:(425,67),31:(620,159)}
    totals={28:[2,8,2,0,107,1853079,0,57,3],29:[16,41,16,0,1444,54520154,0,674,18],30:[72,218,72,84,4209700,500801469,13546,373820,401868],31:[405,662,424,9685,130356483,2512272539,2685768,9597276,11702827]}
    for n in range(args.first,args.last+1):
        ps=list(patterns(n))
        surv=[g for g in ps if admissible(g)]
        print(f"n={n} patterns={len(ps)} survivors={len(surv)}",flush=True)
        if n in expected: assert (len(ps),len(surv))==expected[n]
        if args.base_only: continue
        sums=[0]*9
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            for g,lines,counts in pool.map(lambda g:run_one(g,exe),surv):
                print("PAT",*g)
                print(*lines,sep="\n",flush=True)
                sums=[a+b for a,b in zip(sums,counts)]
        print("TOTAL",n,sums,flush=True)
        if n in totals: assert sums==totals[n]
if __name__=="__main__":
    main()
