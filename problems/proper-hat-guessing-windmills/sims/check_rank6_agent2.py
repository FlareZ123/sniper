#!/usr/bin/env python3
"""Exact q=15 rank-six winning certificate; no numerical solver."""
from itertools import combinations as C
from pathlib import Path
import json
D=json.loads(Path(__file__).with_name('rank6-certs-agent2.json').read_text())
assert D['q']==15 and D['r']==6
V=tuple(range(15))
cs=list(C(range(1,15),5))
assert len(cs)==2002 and len(D['tables'])==2
G=[dict(zip(cs,map(lambda v:int(v,16),a))) for a in D['tables']]
assert all(len(a)==2002 for a in D['tables'])
assert all(v in range(1,15) and v not in c for g in G for c,v in g.items())
def hit(s,x,T):
    return any((x+G[s][tuple(sorted((v-x)%15 for v in T if v!=u))])%15==u for u in T)
n=0;ec=[0,0]
for x,y in C(V,2):
    ok=[True,True]
    for T in C([v for v in V if v not in (x,y)],6):
        for s in range(2):
            ok[s]&=hit(s,x,T) or hit(s,y,T)
            n+=1
    assert any(ok)
    for s in range(2):ec[s]+=ok[s]
assert n==360360 and ec==[60,45]
print('PASS rank6 q15',n,'edges',ec)
