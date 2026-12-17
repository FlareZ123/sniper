#!/usr/bin/env python3
"""Replay every exact excluded histogram domain, or one numbered shard."""
import argparse
from collections import Counter
from math import comb
import re
import subprocess

JOBS = [
    (16,1,8,0,0),(17,1,8,1,1),(18,1,8,21,21),
    (19,1,8,164,164),(20,1,8,726,726),(21,1,8,2275,2275),
    (22,1,8,5633,5633),(23,1,8,11729,11729),
    (21,9,9,25414,24598),(22,9,9,47809,47566),(23,9,9,79850,79639),
    (24,1,14,17280122,9959943),(25,1,13,10979194,8635973),
    (25,14,14,8406510,2762561),(26,1,14,21127496,12619690),
    (27,1,14,22466847,13589774),(28,1,14,23397688,14298874),
    (29,1,14,23935501,14751431),
]

def balanced(s,k):
    q,t=divmod(s,k)
    return k*comb(q,2)+t*q

def formal_two_run():
    """Exact energy upper bound for the eight collision-free two-run patterns."""
    expected = [[17,18,19],[17,18],[],[],[],[17],[17],[17]]
    for a in range(9,17):
        b=17-a
        points=[(x,0) for x in range(a)]+[(x,1) for x in range(b)]
        w=sorted(Counter((y[0]-x[0],y[1]-x[1])
            for i,x in enumerate(points) for y in points[i+1:]).values(), reverse=True)
        r=len(w)
        assert r==15+a and sum(w)==136 and w[0]==15
        good=[]
        for m in range(17,27):
            L=m-15
            P=[min(j*m-comb(j+1,2) if j<=m else comb(m,2),
                   comb(m,2)-(r-j)*L,16*j) for j in range(r+1)]
            if min(P)<0:
                continue
            if sum(w[i]*(P[i+1]-P[i]) for i in range(r))>=balanced(17*(m-1),m+13):
                good.append(m)
        assert good==expected[a-9],(a,good)
    assert 15*3**2<257
    print("formal two-run energy table PASS",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--shard",type=int)
    args=parser.parse_args()
    formal_two_run()
    excluded={(r,w) for r,lo,hi,_,_ in JOBS for w in range(lo,hi+1)}
    assert len(excluded)==sum(hi-lo+1 for _,lo,hi,_,_ in JOBS)
    assert excluded=={(r,w) for r in range(16,30) for w in range(1,15)
                      if r>=24 or w<=8 or (r>=21 and w==9)}
    assert sum(j[3] for j in JOBS)==127766980
    assert sum(j[4] for j in JOBS)==76790598
    subprocess.run(["g++","-O3","-std=c++17","scalar17.cpp","-o","scalar17"],check=True)
    jobs=JOBS if args.shard is None else [JOBS[args.shard]]
    for r,lo,hi,leaves,subpass in jobs:
        s=subprocess.check_output(["./scalar17",str(r),str(lo),str(hi)],text=True)
        lines=s.splitlines()
        assert tuple(map(int,re.findall(r"\d+",lines[0])))==(r,lo,hi,leaves,subpass)
        rows=[tuple(map(int,x.split(","))) for x in lines[1:]]
        assert [x[0] for x in rows]==list(range(17,25))
        assert all(len(x)==6 and x[3:]==(0,99,0) for x in rows)
        print(s,end="",flush=True)
    print("exact excluded histogram domains PASS",flush=True)

if __name__=="__main__":
    main()
