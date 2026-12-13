#!/usr/bin/env python3
from pathlib import Path
import sys
groups=[tuple(map(int,l.split())) for l in Path(sys.argv[1]).read_text().splitlines()]
assert len(groups)==14 and sum(hi-lo+1 for b,c,lo,hi in groups)==27
expected=set()
for i in range(len(groups)):
    if i in (0,2,4):
        for lo,hi in ((3,4),(4,5),(5,61)):
            expected.add((i,'AP3',(3,lo,hi)))
        expected.add((i,'APFREE',(0,0,61)))
    else:
        expected.add((i,'AP3',()))
        expected.add((i,'APFREE',()))
totals=[0]*9
seen=set()
for line in Path(sys.argv[2]).read_text().splitlines():
    a=line.split()
    assert a[0]=='ROW' and len(a) in (16,20)
    i=int(a[1]);mode=a[6]
    assert tuple(map(int,a[2:6]))==groups[i]
    shard=()
    if len(a)==20:
        assert a[16]=='SHARD';shard=tuple(map(int,a[17:20]))
    key=(i,mode,shard)
    assert key in expected and key not in seen;seen.add(key)
    x=list(map(int,a[7:16]));assert x[-1]==0
    totals=[u+v for u,v in zip(totals,x)]
assert seen==expected and len(seen)==34
assert totals==[605535621,53794081,7900755,30254485,327057188,15308,4897376,129620411,0]
print('PASS: 27 profiles, 14 groups, 34 complete subrows/shards')
