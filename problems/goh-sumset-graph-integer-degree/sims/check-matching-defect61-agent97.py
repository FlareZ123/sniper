#!/usr/bin/env python3
from collections import defaultdict
import sys
p=61
rows=defaultdict(list)
for b in range(2,p):
    for c in range(2,p-b+1):
        if b+2*c>33: continue
        for s in range(2*b+c-1,p):
            if 43*b*(2*c-3)<234*s: continue
            if any(k*(min(p,2*c-k)-(p-s))>c for k in range(1,c+1)): continue
            rows[b,c].append(s)
assert sum(map(len,rows.values()))==71 and len(rows)==21
groups=[]
for (b,c),ss in sorted(rows.items()):
    assert ss==list(range(ss[0],ss[-1]+1))
    groups.append((b,c,ss[0],ss[-1]))
seen=set(); totals=[0]*9
for line in open(sys.argv[1]):
    a=line.split()
    assert a[0]=='ROW' and len(a)==16
    i=int(a[1]); mode=a[6]
    assert 0<=i<len(groups) and tuple(map(int,a[2:6]))==groups[i]
    assert mode in ('AP3','APFREE') and (i,mode) not in seen
    seen.add((i,mode)); x=list(map(int,a[7:]))
    assert x[-1]==0
    totals=[u+v for u,v in zip(totals,x)]
assert len(seen)==42
assert totals==[647165072,440089084,43010317,84751871,463052,180793,30362510,2146691,0]
print('PASS: all 71 profiles in 21 groups, 42 subrows, no qualifying witness')
