#!/usr/bin/env python3
"""Parse all disjoint residue pairs from a complete compact scan, form D targets."""
from generate import col, inverse, apply
from math import comb
import re,sys
I=inverse([col('D',r) for r in range(1,8)])
lines=open(sys.argv[1]).read().splitlines();cases=[]
for i,l in enumerate(lines):
    if not l.startswith('pair '):continue
    r1,r2=map(int,re.search(r'ranks=(\d+),(\d+)',l).groups())
    def parse(s):return [(x[0],int(x[1:])) for x in s.strip().split()] if s.strip()!='(empty)' else []
    a,b=parse(lines[i+1]),parse(lines[i+2]);assert sum(r for _,r in a)==r1 and sum(r for _,r in b)==r2 and not set(a)&set(b)
    v=[sum(col(t,r)[j] for t,r in b)-sum(col(t,r)[j] for t,r in a) for j in range(7)]
    w=apply(I,v);assert all(x.denominator==1 for x in w)
    T=[int(sum(w[k-1]*comb(k,j) for k in range(1,8))) for j in range(1,8)]
    cases.append((149-r1,149-r2,*T))
assert len(cases)==sum(int(re.search(r'\bpairs=(\d+)',l)[1]) for l in lines if l.startswith('K='))
print(len(cases))
for x in cases: print(*x)
