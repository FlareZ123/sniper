#!/usr/bin/env python3
from collections import defaultdict
import sys
p=61;rows=defaultdict(list);n=excluded=0
for b in range(2,p):
    for c in range(2,p-b+1):
        if min(b,c)>=4 and b+2*c>36: continue
        for s in range(2*b+c-1,p):
            if 43*b*(2*c-4)<234*s or p-s<2*c-3-c//2: continue
            if any(k*(min(p,2*c-k)-(p-s))>2*c for k in range(1,c+1)): continue
            n+=1
            e=s-2*b-c+1
            if e<=2 and min(b,p-s)>=e+3 and c-2>e+1:
                excluded+=1; continue
            rows[b,c].append(s)
assert (n,excluded,len(rows),sum(map(len,rows.values())))==(146,85,18,61)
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
assert len(seen)==36
assert totals==[968577230,654525883,59114707,88168991,42051601,70342,21742194,1883595,0]
print('PASS: 85 near-critical profiles, 61 profiles in 18 exact groups, 36 subrows, no qualifying witness')
