#!/usr/bin/env python3
"""Check complete run outputs (stdout and stderr for q=3,4)."""
from fractions import Fraction as F
import sys
from pathlib import Path
assert len(sys.argv)==5
S={F(x) for x in """1/17 1/16 1/15 1/14 1/13 1/12 1/11 1/10 1/9 1/8 2/15 1/7 2/13 1/6 2/11 1/5 3/14 2/9 3/13 1/4 3/11 2/7 3/10 4/13 1/3 4/11 3/8 5/13 2/5 5/12 3/7 4/9 5/11 1/2 6/11 5/9 4/7 3/5 5/8 7/11 2/3 7/10 5/7 3/4 7/9 4/5 5/6 6/7 7/8 8/9""".split()}
assert len(S)==50
H=[1,1,1,2,3,6,14,32,76,195,522]
for q,output,counts,expected in [(3,sys.argv[1],sys.argv[2],(96854790,31836,40015,642,42)),(4,sys.argv[3],sys.argv[4],(51276268,1562,310,180,22))]:
    lines=[list(map(int,l.split())) for l in Path(counts).read_text().splitlines()]
    domain=set()
    for d in range(2,(76 if q==3 else 110)+1):
        for n in range(q+1,q+6):
            if d>H[n] or n<=2*q:continue
            for e in range(q+1):
                L=n-e; need=max(0,2*(3*q-e-n)+1)
                if L<2 or need>L or (d%2 and need):continue
                if q==4 and d>[4,10,32,110,55][e]:continue
                domain.add((q,n,d,e))
    assert len(lines)==len(domain) and {tuple(x[:4]) for x in lines}==domain
    assert tuple(sum(x[j] for x in lines) for j in range(4,8))==expected[:4]
    rows=[list(map(int,l.split())) for l in Path(output).read_text().splitlines()]
    assert len(rows)==expected[3]
    R={F(x[3]-q*x[2],x[2]) for x in rows}
    assert len(R)==expected[4] and R<=S
    print(q,expected,"PASS")
