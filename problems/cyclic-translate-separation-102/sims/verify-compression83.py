#!/usr/bin/env python3
"""Check exact shard coverage or independently validate any 20-row witness."""
import math, pathlib, re, sys
k, shards = map(int,sys.argv[1:3])
files = pathlib.Path(sys.argv[3])
A=[0,1,4,43,54,71,74,85,98,100]
B=[0,2,10,22,34,40,47,55,66,89]
D={201,134,151,20,199,98,64,130,10,77,203,171,39,86,57,76,31,72,106,172,125}
roots=math.comb(21,k); seen=set(); total=nodes=0; witnesses=[]
for p in sorted(files.rglob("shard-*.log")):
    txt=p.read_text()
    m=re.search(r"^END k=(\d+) shard=(\d+) shards=(\d+) roots=(\d+) ordinal=(\d+) found=([01]) mask=(-?\d+) nodes=([\d,]+) prunes=([\d,]+)$",txt,re.M)
    assert m, p
    a,i,b,c,d,found,mask=map(int,m.groups()[:7])
    assert (a,b)==(k,shards) and 0<=i<shards and i not in seen, (p,m.groups())
    seen.add(i)
    if found:
        line=re.search(r"^WITNESS(?: \d+){20}$",txt,re.M)
        assert line,p
        ids=list(map(int,line[0].split()[1:]))
        assert len(set(ids))==20 and all(0<=x<204 for x in ids)
        assert len(set(ids)&D)==21-k
        sig=[0]*102
        for j,s in enumerate(ids):
            for x in A if s<102 else B: sig[(s+x)%102]|=1<<j
        assert len(set(sig))==102
        witnesses.append(ids)
    else:
        assert d==roots and c==(roots+shards-1-i)//shards and mask==-1,p
        total+=c;nodes+=sum(map(int,m[8].strip(",").split(",")))
assert seen==set(range(shards)),seen
if witnesses:
    print("VERIFIED WITNESS",witnesses)
else:
    assert total==roots
    print("ALL ROOTS UNSAT",k,"roots",total,"nodes",nodes)
