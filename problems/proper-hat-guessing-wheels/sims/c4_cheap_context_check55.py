#!/usr/bin/env python3
import sys
from collections import defaultdict
S=defaultdict(set); D=set(); counts=[0,0,0]
for l in open(sys.argv[1]):
 if not l.startswith('RULE '):continue
 t,*a=map(int,l.split()[1:]);assert len(a)==16 and 0<=t<=2
 counts[t]+=1
 for j,m in enumerate(a):assert 0<=m<128 and m.bit_count()==2 and (j%8==7 or not (m>>j%8&1))
 assert (a[7]&a[15]).bit_count()==t
 x=[sum(m>>b&1 for m in a[:8]) for b in range(7)];y=[sum(m>>b&1 for m in a[8:]) for b in range(7)]
 r=[a[7]>>b&1 for b in range(7)];s=[a[15]>>b&1 for b in range(7)]
 S[t].add(tuple(sorted(zip(x,y,r,s))))
 D.update([tuple(sorted(x)),tuple(sorted(y))])
assert counts==[316,6768,4956]
assert [len(S[t]) for t in range(3)]==[22,258,160]
assert len(D)==14 and max(max(d) for d in D)==5
for t in range(3):
 for z in sorted(S[t]):print(t,*sorted(64*(2*r+s)+8*(x-r)+(y-s) for x,y,r,s in z))
